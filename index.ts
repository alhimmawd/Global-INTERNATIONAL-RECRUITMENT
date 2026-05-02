import i18n from "i18next";
import { initReactI18next } from "react-i18next";
import en from "@/i18n/locales/en/common.json";
import ar from "@/i18n/locales/ar/common.json";
import am from "@/i18n/locales/am/common.json";
import de from "@/i18n/locales/de/common.json";
import it from "@/i18n/locales/it/common.json";

export const resources = {
  en: { translation: en },
  ar: { translation: ar },
  am: { translation: am },
  de: { translation: de },
  it: { translation: it }
} as const;

void i18n.use(initReactI18next).init({
  resources,
  lng: "en",
  fallbackLng: "en",
  interpolation: {
    escapeValue: false
  }
});

export default i18n;
