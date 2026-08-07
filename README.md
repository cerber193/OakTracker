# OakGrove Lab — Лабораторный стенд Active Directory

## 📋 Описание проекта
Учебный лабораторный стенд для изучения системного администрирования, сетей и Active Directory. Развёрнут контроллер домена на Samba AD (Ubuntu Server), клиенты на Windows 10 Pro.

## 🛠️ Технологии
- **Сервер:** Ubuntu Server 24.04 LTS, Samba AD DC
- **Сети:** DNS (Samba Internal), Kerberos, DHCP
- **Клиенты:** Windows 10 Pro, VirtualBox VM
- **Инструменты:** PuTTY, Git, VirtualBox, Bash

## ✅ Этап 1: Инфраструктура (ЗАВЕРШЁН)

### Сеть
- Изолированная лабораторная подсеть: `10.0.0.0/24`
- Сервер: `10.0.0.10`
- Клиенты: `10.0.0.2` (ноутбук), `10.0.0.1` (хост)

### Контроллер домена
- Домен: `OAKGROVE.LOCAL`
- Samba AD DC (DNS, Kerberos)
- Администратор: `Administrator@OAKGROVE.LOCAL`

### Клиенты
- "Старик" (Asus K93SV, i7, 8GB): Windows 7 → Windows 10 Pro → введён в домен ✅
- Windows 10 VM клиент (в процессе)

### Решённые проблемы
- Конфликт подсетей Wi-Fi/Ethernet → перенос на `10.0.0.0/24`
- Windows 7 Home не поддерживает домен → обновление до Windows 10 Pro
- Установка Windows 10 без флешки → HTTP-сервер Python + Ethernet
- Баги Samba AD на Ubuntu 24.04 → ручная установка модулей LDB

## 📅 План развития
| Этап | Задача | Статус |
|------|--------|--------|
| 1 | Инфраструктура (AD, DNS, Kerberos) | ✅ Готово |
| 2 | Bash-скрипты, cron | ✅ Готово |
| 3 | Docker (Nginx + PostgreSQL) | ✅ Готово |
| 4 | Docker Compose | ✅ Готово |
| 5 | PostgreSQL (CRUD) | ✅ Готово |
| 6 | Java Core | 🟡 В процессе |
| 7 | Kubernetes (Minikube) | 🟡 Теория |
| 8 | CI/CD (GitLab) | ⬜ |
| 9 | Сети (OSI, TCP/IP) | 🟡 В процессе |
| Dev | Java Core, OakTracker | 🟡 В процессе |

## 📂 Структура проекта
oakgrove-lab/
├── README.md
├── screenshots/
├── configs/
│ ├── smb.conf
│ ├── krb5.conf
│ └── hosts
├── scripts/
└── docs/

---

## 🎯 Цель проекта
Получить практические навыки администрирования Windows/Linux-сетей, Active Directory, DNS, Kerberos для позиции помощника системного администратора.

## 🧰 Стек
- Ubuntu Server 24.04 LTS
- Samba AD DC
- Windows 7 / Windows 10 (клиенты)
- VirtualBox
- PuTTY, SSH