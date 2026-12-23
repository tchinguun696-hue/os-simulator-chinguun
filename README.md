# OS Page Replacement Simulator (PowerShell)

**Хичээл:** DOST313 - Үйлдлийн системийн онол  
**Бие даалт:** №7  
**Гүйцэтгэсэн:** Т.Чингүүн  
**Журнал:** 25  
**Вариант:** 5  
**Хэл:** Windows PowerShell 5.1+

## Зорилго
FIFO болон LRU хуудас солих алгоритмыг PowerShell ашиглан загварчилж, фрэймийн агуулга, page fault, page hit-ийг алхам бүрээр харуулах.

## Файл
- `simulator.ps1` - FIFO, LRU алгоритм болон харьцуулалт.
- `README.md` - ажиллуулах заавар, үр дүн, шалгалт.

## Ажиллуулах
`simulator.ps1` болон `README.md` файлыг `Desktop\OS-Simulator` хавтсанд хадгална.

PowerShell нээгээд:

```powershell
cd "$HOME\Desktop\OS-Simulator"
.\simulator.ps1
```

Хэрэв `running scripts is disabled` алдаа гарвал зөвхөн тухайн PowerShell цонхонд:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\simulator.ps1
```

Өөр өгөгдөл турших:

```powershell
.\simulator.ps1 -Algo FIFO -Frames 2 -Ref '1,2,1,2'
.\simulator.ps1 -Algo LRU -Frames 3 -Ref '1,3,0,3,5,6,3,1,0,5,6,4,3,1,6'
```

## Алгоритм
- **FIFO:** хамгийн түрүүнд орсон хуудсыг эхэлж гаргана. Hit үед FIFO дараалал өөрчлөгдөхгүй.
- **LRU:** хамгийн удаан ашиглагдаагүй хуудсыг гаргана. Hit үед сүүлийн ашигласан алхмыг шинэчилнэ.

## Вариант 5
Лавлах мөр: `1,3,0,3,5,6,3,1,0,5,6,4,3,1,6`  
Фрэйм: `3`  
Нийт хандалт: `15`

| Алгоритм | Fault | Hit |
|---|---:|---:|
| FIFO | 14 | 1 |
| LRU | 13 | 2 |

Энэ өгөгдөлд LRU нь FIFO-оос нэгээр цөөн fault гаргана.

## 3 шалгах тохиолдол
1. Вариант 5, 3 фрэйм: FIFO 14, LRU 13.
2. `1,2,1,2`, 2 фрэйм: FIFO 2, LRU 2.
3. `7,7,7`, 1 фрэйм: FIFO 1, LRU 1.

Хамгаалалтад PowerShell-ийн бодит гаралт болон GitHub Commits-ийн screenshot оруулна.

## GitHub
[os-simulator-chinguun](https://github.com/tchinguun696-hue/os-simulator-chinguun)

Гүйцэтгэлийн хэлбэр: багшийн зөвшөөрлөөр ганцаарчилсан.

## Эх сурвалж, тусламж
DOST313 Бие даалт №7. PowerShell код, README боловсруулахад Microsoft Copilot-оос тусламж авсан. Бодит ажиллуулалтын үр дүнг өөрийн компьютерт баталгаажуулна.

## Эх сурвалж ба тусламж

- DOST313, **Бие даалт №7**, "Нөөц удирдлагын симулятор бүтээж хамгаалах (Git)".
- Кодын загвар, тайлбар, README боловсруулахад **Microsoft Copilot**-оос тусламж авсан. Гүйцэтгэлийг өөрийн компьютер дээр шалгасан.
