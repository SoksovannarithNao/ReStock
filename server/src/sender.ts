export type Language = 'km' | 'en';
export type EmailKind = 'verify_email' | 'reset_password' | 'already_registered';

export interface Sender {
  email(to: string, kind: EmailKind, language: Language, code?: string): Promise<void>;
  phoneCode(to: string, code: string): Promise<void>;
}

export function logSender(write: (line: string) => void): Sender {
  return {
    async email(to, kind, language, code) {
      write(
        code
          ? `email code for ${to}: ${code} (${kind}, ${language})`
          : `email to ${to}: ${kind} (${language})`,
      );
    },
    async phoneCode(to, code) {
      write(`phone code for ${to}: ${code}`);
    },
  };
}
