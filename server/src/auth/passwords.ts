import argon2 from 'argon2';

const dummyHash = argon2.hash('no account has this password');

export const hashPassword = (password: string) => argon2.hash(password);

export async function passwordMatches(hash: string | null, password: string): Promise<boolean> {
  const matches = await argon2.verify(hash ?? (await dummyHash), password);
  return hash !== null && matches;
}
