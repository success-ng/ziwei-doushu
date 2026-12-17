import { kot, setLanguage, t } from 'iztro/lib/i18n';

export type IztroLanguage = 'zh-CN' | 'vi-VN';

export function iztroLanguageOf(locale: 'zh' | 'vi'): IztroLanguage {
  return locale === 'vi' ? 'vi-VN' : 'zh-CN';
}

/** Đưa nhãn iztro (bất kỳ ngôn ngữ) về tiếng Trung, để đối chiếu độ sáng và cách cục. */
export function zhFromIztro(text: string): string {
  if (!text) return text;
  const key = kot<string>(text);
  if (!key || key === text) return text;
  setLanguage('zh-CN');
  return t<string>(key) || text;
}

/** Dịch một nhãn tiếng Trung bằng từ điển iztro. Không có khóa thì giữ nguyên. */
export function iztroLabel(text: string, language: IztroLanguage = 'zh-CN'): string {
  if (!text || language === 'zh-CN') return text;
  if (text.startsWith('化')) {
    const rest = iztroLabel(text.slice(1), language);
    if (rest !== text.slice(1)) return `Hóa ${rest}`;
  }
  const key = kot<string>(text);
  if (!key || key === text) return text;
  setLanguage(language);
  const translated = t<string>(key);
  setLanguage('zh-CN');
  return translated || text;
}
