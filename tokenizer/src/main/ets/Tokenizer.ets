import tokenizer from 'libtokenizer.so';
import { common } from '@kit.AbilityKit';
import fileIo from '@ohos.file.fs';
import { BusinessError, zlib } from '@kit.BasicServicesKit';

const TAG = "[Tokenizer]";

export class Tokenizer {
  private static initiated: boolean = false;

  static init(context: common.Context): Promise<boolean> {
    return new Promise((resolve, reject) => {
      if (Tokenizer.initiated) {
        resolve(true);
        return;
      }
      Tokenizer.copy(context).then((dir) => {
        const flag = tokenizer.init(dir);
        Tokenizer.initiated = flag;
        resolve(flag);
      }).catch((error: BusinessError) => {
        reject(error);
      });
    });
  }

  static cut(sentence: string): Array<string> {
    if (!Tokenizer.initiated) {
      return [];
    }
    return tokenizer.cut(sentence);
  }

  private static copy(context: common.Context): Promise<string> {
    return new Promise((resolve, reject) => {
      let sandboxPath = context.filesDir;
      const dir = sandboxPath + "/dict";
      if (fileIo.accessSync(dir)) {
        resolve(dir);
        return;
      }
      const rawFileName = "dict.zip";
      context.resourceManager.getRawFd(rawFileName, (err, data) => {
        if (err != null) {
          console.error(TAG, `getRawFd error: [${ err.code }]${ err.message }`);
          reject(err);
          return;
        }
        // 1、将压缩文件解压到临时目录
        let tmpPath = fileIo.mkdtempSync(sandboxPath + "/XXXXXX");
        let filePath = context.tempDir + "/tmp.zip";
        console.log(TAG, `copy dict.zip to ${ filePath }`);
        const dest = fileIo.openSync(filePath, fileIo.OpenMode.CREATE | fileIo.OpenMode.READ_WRITE);
        let bufsize = 4096;
        let buf = new ArrayBuffer(bufsize);
        let off = 0, len = 0, readedLen = 0;
        while (len = fileIo.readSync(data.fd, buf, { offset: data.offset + off, length: bufsize })) {
          readedLen += len;
          fileIo.writeSync(dest.fd, buf, { offset: off, length: len });
          off = off + len;
          if ((data.length - readedLen) < bufsize) {
            bufsize = data.length - readedLen;
          }
        }
        fileIo.close(dest.fd);

        // 2、对沙箱路径下的压缩文件进行解压
        zlib.decompressFile(filePath, sandboxPath, (err, data) => {
          // 删除文件夹
          fileIo.rmdir(tmpPath, (err, data) => {
            if (err != null) {
              console.error(TAG, `rmdir tmpPath error: [${ err.code }]${ err.message }`);
            } else {
              console.log(TAG, "rm tmpPath success");
            }
          });

          // 关闭原始文件描述符
          context.resourceManager.closeRawFd(rawFileName, (err, data) => {
            if (err != null) {
              console.error(TAG, `closeRawFd error: [${ err.code }]${ err.message }`);
            } else {
              console.log(TAG, "closeRawFd success");
            }
          });

          if (err != null) {
            console.error(TAG, `decompressFile error: [${ err.code }]${ err.message }`);
            reject(err);
          } else {
            console.log(TAG, "decompressFile success");
            setTimeout(() => {
              resolve(sandboxPath);
            }, 500);
          }
        });
      });
    });
  }
}