import { ApiError } from '../errors.js';

const emailPattern = /^[^\s@\p{Cc}]+@[^\s@\p{Cc}]+\.[^\s@\p{Cc}]+$/u;

export function normaliseEmail(value: string): string {
  const email = value.trim().toLowerCase();
  if (email.length > 254 || !emailPattern.test(email)) {
    throw new ApiError('invalid_input', 'Invalid email');
  }
  return email;
}

export function normalisePhone(value: string): string {
  const typed = value.replace(/[\s().-]/g, '');
  let phone = typed;
  if (typed.startsWith('00')) phone = `+${typed.slice(2)}`;
  else if (typed.startsWith('0')) phone = `+855${typed.slice(1)}`;
  else if (typed.startsWith('855')) phone = `+${typed}`;
  else if (!typed.startsWith('+')) phone = `+855${typed}`;
  if (phone.startsWith('+8550')) phone = `+855${phone.slice(5)}`;
  const valid = phone.startsWith('+855')
    ? /^\+855[1-9]\d{7,8}$/.test(phone)
    : /^\+[1-9]\d{7,14}$/.test(phone);
  if (!valid) throw new ApiError('invalid_phone', 'Invalid phone number');
  return phone;
}

export function cleanDeviceName(value: string | undefined): string | null {
  const name = value?.replace(/\p{Cc}/gu, '').trim();
  return name ? name : null;
}
