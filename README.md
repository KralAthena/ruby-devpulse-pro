# 💎 Ruby Dev-Pulse PRO

![Build Status](https://img.shields.io/badge/Status-Stable-success?style=for-the-badge)
![Ruby](https://img.shields.io/badge/Ruby-3.4-CC342D?style=for-the-badge&logo=ruby&logoColor=white)
![Sinatra](https://img.shields.io/badge/Sinatra-4.2-000000?style=for-the-badge&logo=sinatra&logoColor=white)
![SQLite](https://img.shields.io/badge/Database-SQLite3-07405E?style=for-the-badge&logo=sqlite&logoColor=white)

**Ruby Dev-Pulse PRO**, modern yazılım ekiplerinin nabzını tutan, yüksek performanslı bir yönetim ve analitik ekosistemidir. Hem **hızlı veri girişi** için optimize edilmiş bir Terminal (CLI) motoruna, hem de **üst düzey yönetici raporlaması** için tasarlanmış bir Web Dashboard'una sahiptir.

---

## 📸 Proje Ön İzleme (Preview)

### 🖥️ Web Analitik Paneli (v2.0 Elite)
*Karanlık tema, Glassmorphism tasarımı ve dinamik grafiklerle veriyi sanata dönüştüren arayüz.*
![Web Dashboard](screenshots/web_preview.png)

### ⌨️ Terminal Yönetim Konsolu
*Sade, hızlı ve renkli. Veri girişini keyfe dönüştüren etkileşimli kontrol merkezi.*
![Terminal Dashboard](screenshots/terminal_preview.png)

---

## 🏗️ Sistem Mimarisi (Architecture)

Proje, veritabanı merkezli bir "Single Source of Truth" (Tek Doğruluk Kaynağı) felsefesiyle çalışır:

```mermaid
graph TD
    subgraph "Kullanıcı Etkileşimi"
        CLI(Terminal v2.0)
        Web(Web Dashboard)
    end

    subgraph "Mantıksal Katman"
        AR(ActiveRecord ORM)
        Sinatra(Sinatra Web Server)
    end

    subgraph "Veri Katmanı"
        DB[(SQLite3 Database)]
    end

    CLI <--> AR
    Web <--> Sinatra
    Sinatra <--> AR
    AR <--> DB
```

---

## 🌟 Ana Özellikler

- **Hibrit Senkronizasyon:** Terminalden eklediğiniz veri, saniyesinde Web panelinde grafiğe yansır.
- **Dinamik Veri Analizi:** Chart.js entegrasyonu ile ünvan ve yetkinlik dağılımları anlık hesaplanır.
- **Akıllı Arama:** Ruby tabanlı gelişmiş filtreleme mekanizması.
- **Faker API Desteği:** Tek komutla gerçekçi test verileri oluşturma yeteneği.
- **Modern UI/UX:** `Outfit` tipografisi ve `Inter` tabanlı modern tasarım dili.

---

## 🛠️ Hızlı Başlangıç

### 📦 Bağımlılıklar
```bash
gem install sinatra activerecord sqlite3 faker terminal-table colorize tty-font tty-cursor
```

### 🚀 Çalıştırma

**1. Web Panelini Aç:**
```bash
ruby app.rb
```
*Giriş: `http://localhost:4567`*

**2. Terminal Konsolunu Aç:**
```bash
ruby devpulse.rb
```

---

## 📈 Gelecek Planı (Roadmap)
- [ ] **Kullanıcı Yetkilendirme:** Yönetici girişi ve yetki seviyeleri.
- [ ] **Export Modülü:** Verileri PDF ve Excel olarak dışa aktarma.
- [ ] **Canlı API:** Diğer uygulamalar için RESTful API desteği geliştirme.

---

## 📂 Dosya Organizasyonu
- `app.rb` -> Web Sunucusu & Rotalar
- `devpulse.rb` -> Ana Kontrol Motoru (CLI)
- `views/` -> UI Şablonları
- `public/css/` -> Tasarım Sistemi
- `db/` -> Güvenli Veri Depolama

---

> **Profesyonel Not:** Bu proje, Ruby dilinin hem sistem araçları (CLI) hem de web teknolojilerindeki gücünü kanıtlamak için geliştirilmiş bir **Full-Stack** bir örnektir. 🚀💎
