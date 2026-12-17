<div align="center">

# Tử Vi Đẩu Số · Bộ máy lập lá số mã nguồn mở

### Thuật toán là trí tuệ truyền thống được công khai, không nên bị khóa sau bức tường

[![CI](https://github.com/Renhuai123/ziwei-doushu/actions/workflows/ci.yml/badge.svg)](https://github.com/Renhuai123/ziwei-doushu/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/code-MIT-blue.svg)](./LICENSE)
[![Dataset: CC BY 4.0](https://img.shields.io/badge/dataset-CC%20BY%204.0-green.svg)](./DATASET-LICENSE)

[简体中文](./README.md) · [繁體中文](./README.zh-Hant.md) · [English](./README.en.md) · [日本語](./README.ja.md) · **Tiếng Việt**

</div>

## 1. Bối cảnh và hiện trạng

Thầy Ni Hại Hạ để lại trong «Thiên Kỷ» một bản ghi giảng Tử Vi Đẩu Số. Thầy dùng từng lá số để giảng những câu sao trong cổ thư: sao hội nhau thế nào, các cung hô ứng ra sao, và cùng một cách cục vì sao lại có cách xét khác khi đổi cung.

Chúng tôi muốn nhiều người hơn có thể học môn này một cách có hệ thống. Vì vậy **nguyên văn cổ thư, ghi chú trên lớp, mã lập lá số và dữ liệu lá số** được công bố cùng nhau: người đọc vừa quay lại bài giảng để đối chiếu, vừa tự tính lại.

Chúng tôi đã tách [17 tập ghi hình, tổng cộng 1.604.675 khung hình](./research/nishi-video-reading/README.md#五数字总览). GPT-6.2 Astra, Kimi K3.1 Pro và DeepSeek V4.1 Flash mỗi bên ghi một bản. Ba bản được so từng mục; chỗ còn nghi thì xem lại bài gốc. Kết quả là [26.337 mục ghi chú có mốc thời gian](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/).

Theo lục thập hoa giáp, bộ máy v3.2 lập **518.400 lá số** và sinh khoảng **896 triệu đoạn luận giải**, gồm bản mệnh, mười hai đại hạn và lưu niên từ 1 đến 120 tuổi. [Dữ liệu gốc khoảng **2,362 TB**](#open-data), nén còn khoảng 38,58 GB, có thể tải từng phần.

Tử Vi Đẩu Số là công trình đầu tiên chúng tôi làm tại [Ouranic](https://ouranic.cn/?from=gh-readme). Chúng tôi muốn nối cổ thư, bài giảng và việc thực hành. Ví dụ khi đọc tới «tam phương tứ chính», có thể từ nguyên văn cổ thư mở đúng đoạn thầy Ni vẽ trên bảng, rồi mở một lá số và tự tìm bốn cung đó.

**[Ghi chú trên lớp](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/)** · [Hình](#gallery) · [Tải dữ liệu](https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition) · [Chạy tại máy](#start) · [Cập nhật lần này](#latest)

## 2. Cách làm và phần kỹ thuật

<p align="center"><img src="./docs/guide/overview-en.svg" alt="17 tập bài giảng được chỉnh thành 26.337 mục. Bộ máy lập lá số từ thông tin sinh. Chỉ mục ngày trỏ tới luận giải của 518.400 lá số." width="780"></p>

<p align="center"><a href="#reading-example">Đối chiếu bài giảng</a> · <a href="#chart-example">Ví dụ lập lá số</a> · <a href="#index-example">Tra ngoại tuyến</a> · <a href="#results">Xem kết quả</a></p>

<a name="reading-example"></a>

### 1. «Cung Mệnh ở đây» là ô nào?

Mở [P03, đoạn 14](https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-14.html) và nhìn góc trên bên trái của bảng. Câu 544, thầy Ni nói «cung Mệnh của bạn ở đây» nhưng tay còn che chữ phấn. Đến câu 545 thầy rời tay, [chữ «Mệnh» trên bảng](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P03.html#块14-说法26) hiện ra, viết ngay bên trái chữ «Tỵ».

<p align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-14.html"><img src="https://renhuai123.github.io/nishi-ziwei-biji/huamian/P03/f0039479.jpg" alt="Câu 544, tay thầy che chữ bên cạnh Tỵ." width="49%"></a> <a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P03.html#块14-说法26"><img src="https://renhuai123.github.io/nishi-ziwei-biji/huamian/P03/f0039566.jpg" alt="Câu 545, tay rời đi thì thấy Mệnh và Tỵ cùng một ô." width="49%"></a></p>

Từ Tỵ tìm Dậu và Sửu, ba điểm thành một tam giác. Rồi từ Tỵ nhìn sang cung đối là Hợi. Đó là **tam phương tứ chính** thầy Ni giảng. Đối ba hình dưới và thử tìm bốn chữ đó.

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Astra/%E5%9D%9714-1.svg" alt="Tam phương tứ chính · P03 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Kimi/%E5%9D%9714-1.svg" alt="Tam phương tứ chính · P03 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-DeepSeek/%E5%9D%9714-1.svg" alt="Tam phương tứ chính · P03 · DeepSeek" width="100%"></a></td>
</tr>
</table>

Ba hình nối cùng một nhóm cung. Đầu đường chéo có mũi tên hay không thì [hình gốc vẫn chưa rõ](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P03.html#块14-说法29).

**P03 · 20:27–22:43**　[Đối hình và ba bản ghi](https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-14.html) · [Xem bản đã chỉnh](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P03.html#块14-说法26) · [Thêm hình](#gallery)

### 2. Từ một đoạn video đến một mục tra được

**Trước hết canh theo thời gian.** 17 tập được chia thành 613 đoạn; 23.282 câu phụ đề, mỗi câu một khung hình. Astra, Kimi và DeepSeek mỗi bên ghi thầy nói gì, viết gì, tay chỉ đâu. Phần tóm tắt của từng bên để riêng. Kho giữ [51 bản thảo và 3.121 hình vẽ lại](./research/nishi-video-reading-sanjia/).

**Rồi đối chỗ khác nhau.** Những cách viết khác nhau về cùng một chỗ được xếp trên một dòng, giấu tên mô hình rồi mới chọn. Chỗ lời nói còn tranh cãi thì nghe lại; cử chỉ và chữ phấn thì xem các khung trước sau. Ví dụ [196 chỗ GPT-6.3 Astra xem lại](./research/nishi-video-reading-final/README.md#三怎么做出来的): lúc đó 122 chỗ được viết vào ghi chú, 74 chỗ để [vòng này](#latest) kiểm tiếp.

<p align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P01.html#第17块"><img src="./docs/final-showcase/final-rows.png" alt="P01 đoạn 17, ba bản ghi so từng dòng. Khung xanh là bản được chọn, khung tím là mục viết lại sau khi kiểm." width="720"></a></p>

Hình trên là ví dụ chỉnh [P01, đoạn 17](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P01.html#第17块). **Khung xanh** là bản thảo được chọn, **khung tím** là cách viết mới sau khi kiểm. Trong [JSON](./research/nishi-video-reading-final/数据/) có thể tra theo «tập, khối, số cách nói». [Xem các bước chỉnh](./research/nishi-video-reading-final/README.md#三怎么做出来的)

Cùng một cách cục, đổi cung thì vì sao cách xét lại khác? Trong [P11, đoạn 6](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P11.html#块6-说法18), thầy Ni đổi chỗ cung Mệnh và cung Thiên Di, rồi giảng lại cách xem tại chỗ và nơi khác. Khi đọc đoạn này, hãy xem cử chỉ ở mục ngay trước, rồi mới đọc lời giải thích phía sau.

<a name="chart-example"></a>

### 3. Cùng một giờ sinh, vì sao ra hai lá số?

Lấy một ví dụ trong [kiểm tra hồi quy](./scripts/regression/form-true-solar-day.test.ts). Cả hai đều nhập 23:30 ngày 31 tháng 1 năm 2000, cùng múi giờ UTC+8, chỉ đổi kinh độ từ 120° Đông sang 100° Đông.

Chênh 20° kinh độ thì giờ địa phương chênh 80 phút. Cộng phương trình thời gian ngày đó khoảng −13 phút, [giờ mặt trời thực](./lib/ziwei/true-solar-time.ts) của hai nơi nằm hai bên mốc 23 giờ. Theo quy tắc mặc định giờ Tý muộn sang ngày sau, một lá dùng ngày 1 tháng 2, lá kia vẫn dùng ngày 31 tháng 1.

<p align="center"><img src="./docs/guide/solar-en.svg" alt="100° Đông là 21:56:56, vẫn giờ Hợi trong ngày. 120° Đông là 23:16:56, lập lá số theo giờ Tý ngày hôm sau." width="780"></p>

**Xem lá số ở 120° Đông.** [Lối vào lập lá số](./lib/ziwei/chart-entry.ts) đưa ngày và giờ địa chi đã hiệu chỉnh cho [bộ máy](./lib/ziwei/algorithm.ts). Hình dưới chỉ liệt kê mười bốn chính tinh. Cung Sửu màu xanh đậm ở hàng dưới là cung Mệnh, chủ tinh là Thiên Cơ. Theo tam giác: cung Tỵ có Cự Môn, cung Dậu có Thiên Đồng. Cung đối là cung Mùi, chủ tinh Thiên Lương.

<p align="center"><img src="./docs/guide/chart-en.svg" alt="Cung Mệnh ở Sửu, chủ tinh Thiên Cơ. Tỵ là cung Quan Lộc, Dậu là cung Tài Bạch, Mùi là cung Thiên Di." width="780"></p>

Bài trên lớp xuất phát từ Tỵ, ví dụ này xuất phát từ Sửu. Ba đỉnh tam giác không đổi, **cung đối đổi từ Hợi sang Mùi**. Có thể quay lại [ba hình vừa rồi](#reading-example) để đối.

<details>
<summary>Hai lối vào dành cho người viết mã</summary>

Khi có giờ đồng hồ và kinh độ, dùng [`generateTrueSolarChart`](./lib/ziwei/chart-entry.ts). Hàm này hiệu chỉnh giờ mặt trời thực trước, rồi dùng cùng một thời điểm để lấy giờ địa chi và ngày lập lá số. Nếu đã có ngày lập lá số và chỉ số giờ địa chi, gọi thẳng [`generateChart`](./lib/ziwei/algorithm.ts). `hour` lấy từ 0 đến 11: Tý là 0, Hợi là 11. [Kiểm tra hai lối vào](./scripts/regression/chart-entry.test.ts) đối cung, sao và tứ hóa.

</details>

Cũng có thể mở [trích nguyên văn](./lib/classics/data/quanshu.ts) «Tử Vi Đẩu Số Toàn Thư», tìm «tam phương tứ chính», rồi đối với [cách lấy cung trong mã](./lib/ziwei/patterns.ts).

<a name="index-example"></a>

### 4. Tra một lá số thì cần tải những tệp nào?

[Bản dữ liệu cuối](https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition) chia theo lục thập hoa giáp thành 60 tệp, mỗi tệp 8.640 lá. Khi tra một lá, dùng chỉ mục để biết tên tệp, rồi chỉ tải tệp đó.

Ví dụ nam sinh lúc 20:10 ngày 4 tháng 7 năm 1985 tại Thượng Hải. Công cụ tra ngoại tuyến đổi giờ đồng hồ sang giờ mặt trời thực, rồi ra ngày 17 tháng 5 năm Ất Sửu. Thêm giờ Tuất và giới tính thì được mã lá số `01-05-17-10-male`.

<p align="center"><img src="./docs/guide/lookup-en.svg" alt="Mã lá số của ví dụ Thượng Hải là 01-05-17-10-male, nằm trong tệp jiazi-01-yichou.jsonl.zst." width="780"></p>

`01` ở đầu mã tương ứng Ất Sửu. Tệp này khoảng 652 MB; cộng chỉ mục và công cụ thì khoảng **666 MB**. Dùng [lệnh tra bên dưới](#offline) để đọc bản mệnh, mười hai đại hạn và lưu niên từ 1 đến 120 tuổi.

<a name="results"></a>

## 3. Kết quả

<p align="center"><img src="./docs/guide/report-en.svg" alt="Ghi chú 17 tập Thiên Kỷ, bộ máy lập lá số và bộ dữ liệu v3.2 được công bố." width="780"></p>

<table>
  <thead>
    <tr><th width="140">Đã công bố</th><th>Dùng để làm gì</th></tr>
  </thead>
  <tbody>
    <tr><td><a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/">Ghi chú trên lớp</a></td><td>Tra 26.337 mục theo thời gian, đối lời nói, chữ trên bảng và cử chỉ.</td></tr>
    <tr><td><a href="#engine">Bộ máy lập lá số</a></td><td>Lập lá số tại máy, kiểm sao trong mười hai cung và tứ hóa.</td></tr>
    <tr><td><a href="#datasets">Bộ dữ liệu lá số</a></td><td>Trong 518.400 lá, tra bản mệnh, đại hạn và lưu niên.</td></tr>
  </tbody>
</table>

<a name="open-data"></a>

### Trong 2,362 TB dữ liệu có gì?

Mỗi lá số triển khai theo 13 chủ đề. Bản mệnh có 13 đoạn, mười hai đại hạn có 156 đoạn, 120 lưu niên có 1.560 đoạn, cộng **1.729 đoạn**.

<p align="center"><a href="https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition"><img src="./docs/guide/dataset-en.svg" alt="Bộ dữ liệu Tử Vi Đẩu Số, gốc 2,362 TB, nén còn 38,58 GB. 518.400 lá, mỗi lá 1.729 đoạn, tổng 896.313.600 đoạn luận giải." width="780"></a></p>

**[Tải bản cuối](https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition)** · [Tra một lá theo ngày](#offline) · [Danh mục tệp](https://github.com/Renhuai123/ziwei-doushu/releases/download/final-edition/MANIFEST.json) · [Bảng SHA-256](https://github.com/Renhuai123/ziwei-doushu/releases/download/final-edition/SHA256SUMS.txt)

**518.400 lá từ đâu ra?** Trong lục thập hoa giáp, mỗi năm có 12 tháng âm lịch hợp lệ, mỗi tháng đánh số 30 ngày, mỗi ngày 12 giờ địa chi, rồi chia nam nữ: `60 × 12 × 30 × 12 × 2`. Mỗi tổ hợp là một mã lá số. Phần luận giải do Ouranic v3.2 sinh theo quy tắc, dùng để tra, so và tính lại. Con số này đếm nội dung chương trình sinh ra, không dùng để đo độ đúng của dự đoán ngoài đời.

Chỉ mục lịch kèm theo phủ từ năm 4713 trước Công nguyên đến năm 2099, tổng 2.488.070 ngày. Ngoài ra có giờ mặt trời thực của 35.050 địa điểm thuộc 241 quốc gia và vùng lãnh thổ, cùng 6.220.800 bản ghi chuyển cung của lưu nguyệt, lưu nhật và lưu thời.

<a name="一本轮更新2026-12-15"></a>

<a name="latest"></a>

### Cập nhật lần này (2026-12-15)

<a name="天纪课堂笔记校订"></a>

**Chỉnh ghi chú «Thiên Kỷ».** Lần này xem lại 418 mục, gồm 74 chỗ còn nghi từ lần trước và 344 mục liên quan. 272 mục sửa lời, 146 mục chỉ thêm ghi chú hiệu đính. 29 câu hỏi cũ đã làm rõ, còn 45 câu. Thêm 3 mục chuyển từ «chắc» sang «có thể».

> **Chắc 26.289 · Có thể 47 · Không xác định được 1**
>
> Mức này chỉ nói chúng tôi nắm lời gốc và hình đến đâu. Ghi chú do AI và chương trình sắp xếp, chưa được người đối từng mục.

[48 mục chờ kiểm](https://renhuai123.github.io/nishi-ziwei-biji/daijie/) · [Chữ chưa đọc được ở P15](https://renhuai123.github.io/nishi-ziwei-biji/daijie/#P15-块16-说法20) · [Nhật ký chỉnh](./research/nishi-video-reading-final/更新记录.md)

<details>
<summary>Ví dụ chỉnh · P25, chữ «Tốc Hỷ» viết trên bảng thế nào?</summary>

Trong [đoạn này](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P25.html#块17-说法5), miệng thầy nói «Tốc Hỷ», nhưng chữ trắng viết lại trên bảng trông giống «Liên». Lần này tách riêng phần nghe và phần thấy, và giữ [hình lúc đó](https://renhuai123.github.io/nishi-ziwei-biji/daijie/#P25-块17-说法5).

</details>

<a name="紫微斗数数据集最终版"></a>

**Bản cuối của bộ dữ liệu Tử Vi Đẩu Số.** Mỗi lá có bản mệnh, mười hai đại hạn và lưu niên từ 1 đến 120 tuổi, do Ouranic v3.2 sinh. JSONL gốc 2,362 TB, nén còn khoảng 38,58 GB. Chỉ tra một lá thì tải chỉ mục trước, rồi lấy đúng tệp hoa giáp.

[Tra một lá](#offline) · [Tải bản cuối](https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition) · [Tải bản nhẹ](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v5.0-1950-2050)

<a name="目录"></a>

---

[Hình minh họa](#lessons) · [Bộ máy lập lá số](#engine) · [Phạm vi mã nguồn mở](#scope) · [Tham gia chỉnh](#contribute) · [Giấy phép](#license) · [Các lần cập nhật](#history)

<a name="lessons"></a>
<a name="上一轮更新2026-12-06"></a>
<a name="这里有什么从哪儿看"></a>

### Đọc theo bài giảng

Xem trước [trang lúc đang chỉnh](#walkthrough), hoặc mở thẳng [80 nhóm hình đối chiếu](#gallery) và [16 hình vẽ lại đời đầu](#sketches).

| Muốn đọc thế nào | Bắt đầu từ đây |
| --- | --- |
| Đọc theo bài giảng | [Trang bản cuối](https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/) xếp theo thời gian. Khung xanh đánh dấu bản được chọn, khung tím đánh dấu chỗ viết lại sau khi kiểm. |
| Đối cách ghi ban đầu | [Ba bản ghi độc lập](./research/nishi-video-reading-sanjia/) giữ hình và chữ của từng bên. Có thể đọc từ [80 ca đối chiếu](./research/nishi-video-reading-sanjia/README.md#三80-个案例三家画同一处). |
| Tải và tra | [Bản chữ](./research/nishi-video-reading-final/最终版/) mỗi tập một tệp. [JSON](./research/nishi-video-reading-final/数据/) định vị theo tập, khối và số cách nói. |
| Tìm một câu gốc | [Mục lục câu gốc](#quotes) xếp theo buổi giảng; bấm thời gian để về video. |
| Giúp nhận chữ | [Danh sách chờ kiểm](./research/nishi-video-reading-final/待解的疑问.md) liệt kê chữ không rõ, cử chỉ và chỗ nghe không rõ. Có thể bổ sung từng mục. |

<details>
<summary>Ba bản ghi hợp thành một bản thế nào? Tiến độ từng tập và chỗ tải</summary>

GPT-6.2 Astra, Kimi K3.1 Pro và DeepSeek V4.1 Flash mỗi bên sắp 17 tập. Chúng tôi chia theo thứ tự giảng thành 613 đoạn, đối từng mục với phụ đề, tiếng và hình. Mỗi đoạn trong ghi chú gọi là một «khối».

Bản cuối dùng 18.234 mục của Astra, 3.827 mục của Kimi, 1.406 mục của DeepSeek, và 2.870 mục được viết lại theo kết quả kiểm. Ba bản thảo gốc vẫn tra được. Việc chỉnh có AI hỗ trợ, chưa được người xác minh từng mục.

[Cách sắp](./research/nishi-video-reading-final/README.md#三怎么做出来的) · [Thống kê từng tập](./research/nishi-video-reading-final/数据/统计.json)

<p align="center">
<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/"><picture>
<source media="(prefers-color-scheme: dark)" srcset="./docs/final-progress/progress-en-dark.svg">
<img src="./docs/final-progress/progress-en-light.svg" width="900" alt="Tiến độ 17 tập: số khối mỗi tập; đã xong bao nhiêu khối ở bước ① tìm chỗ khác, ③ Kimi xem mù, ③ DeepSeek xem mù, ④ đối, ⑤ phán, ⑥ chốt; ai làm bước ⑤⑥; phần tổng kết cả tập đã chốt chưa">
</picture></a>
</p>
<p align="center"><sub>Bấm bảng để mở mục lục bản cuối trên trang web</sub></p>
<p align="center"><sub>
<b>Trang web bản cuối</b>&nbsp;&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P01.html">P01</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P03.html">P03</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P05.html">P05</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P07.html">P07</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P09.html">P09</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P11.html">P11</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P13.html">P13</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P15.html">P15</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P17.html">P17</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P19.html">P19</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P21.html">P21</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P23.html">P23</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P25.html">P25</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P27.html">P27</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P29.html">P29</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P37.html">P37</a>&nbsp;·&nbsp;<a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P48.html">P48</a><br>
<b>Bản chữ</b>&nbsp;&nbsp;<a href="./research/nishi-video-reading-final/最终版/P01.md">P01</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P03.md">P03</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P05.md">P05</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P07.md">P07</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P09.md">P09</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P11.md">P11</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P13.md">P13</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P15.md">P15</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P17.md">P17</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P19.md">P19</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P21.md">P21</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P23.md">P23</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P25.md">P25</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P27.md">P27</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P29.md">P29</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P37.md">P37</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/最终版/P48.md">P48</a><br>
<b>JSON</b>&nbsp;&nbsp;<a href="./research/nishi-video-reading-final/数据/P01.json">P01</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P03.json">P03</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P05.json">P05</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P07.json">P07</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P09.json">P09</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P11.json">P11</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P13.json">P13</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P15.json">P15</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P17.json">P17</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P19.json">P19</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P21.json">P21</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P23.json">P23</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P25.json">P25</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P27.json">P27</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P29.json">P29</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P37.json">P37</a>&nbsp;·&nbsp;<a href="./research/nishi-video-reading-final/数据/P48.json">P48</a>
</sub></p>

</details>

<a name="datasets"></a>
<a name="二新最终版开源数据集-final-edition2026-12-15"></a>

<a name="二数据集与离线查询"></a>

## Bộ dữ liệu và tra ngoại tuyến

Khi chọn bản, hãy xem có cần đại hạn và lưu niên hay không. Chỉ đọc bản mệnh thì tải theo năm dương lịch. Tra vận hạn thì tìm tệp hoa giáp đúng với ngày sinh.

| Bản | Nội dung | Sau nén |
| --- | --- | ---: |
| [Bản cuối](https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition) | 518.400 lá, có bản mệnh, đại hạn, lưu niên, kèm chỉ mục lịch | 38,58 GB |
| [Bản nhẹ v5.0](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v5.0-1950-2050) | 1950–2050, luận giải bản mệnh của 885.360 lá | 332 MB |

<a name="offline"></a>
<a name="下载流式解压与离线查询final-edition"></a>

### Tra một lá theo ngày

Ví dụ dưới đây là 20:10 giờ Thượng Hải ngày 4 tháng 7 năm 1985. Cần Node.js 18 trở lên, [GitHub CLI](https://cli.github.com/) và [zstd](https://github.com/facebook/zstd/releases). Cũng có thể tải tay các tệp cùng tên từ [trang phát hành](https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition) và để chung một thư mục trống.

**Bước 1 — tìm tên tệp.** Tải chỉ mục, công cụ và bảng kiểm, rồi chạy các lệnh sau trong thư mục đó.

```bash
gh release download final-edition --repo Renhuai123/ziwei-doushu \
  -p "solar-to-universal-bc4713-ad2099.jsonl.zst" \
  -p "global-true-solar-time.jsonl.zst" -p "yangzhai-64-tianji.json.zst" \
  -p "query-offline.mjs" -p "MANIFEST.json" -p "SHA256SUMS.txt"
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
node query-offline.mjs --date 1985-07-04 --time 20:10 --gender male --city 上海 --dir .
```

**Bước 2 — đọc lá này.** Tìm `datasetPointer.shardFile` trong kết quả. Ví dụ này là Ất Sửu, tên tệp `jiazi-01-yichou.jsonl.zst`. Đổi ngày thì đổi tên tệp theo kết quả bước 1, và sửa tham số truy vấn bên dưới.

```bash
gh release download final-edition --repo Renhuai123/ziwei-doushu -p "jiazi-01-yichou.jsonl.zst"
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
node query-offline.mjs --date 1985-07-04 --time 20:10 --gender male --city 上海 --dir . --extract
```

Mã lá số của ví dụ này là `01-05-17-10-male`. `--extract` hiện tóm tắt lá số và trích bản mệnh. Muốn đọc đủ bản ghi, chạy tại máy lệnh `datasetPointer.decompressCmd` in ra ở bước 1.

<a name="规格final-edition"></a>

<details>
<summary>Tệp, trường và khối lượng của bản cuối</summary>

[Danh mục phát hành](https://github.com/Renhuai123/ziwei-doushu/releases/download/final-edition/MANIFEST.json) ghi kích thước và giá trị kiểm của từng tệp. Bản cuối do Ouranic v3.2 sinh; mỗi lá sắp theo 13 chủ đề.

| Hạng mục | Số lượng hoặc phạm vi |
| --- | --- |
| Chỉ mục lịch | Từ năm 4713 trước Công nguyên đến năm 2099, 2.488.070 ngày dương lịch |
| Lá số | 60 tệp hoa giáp, mỗi tệp 8.640 lá, tổng 518.400 lá |
| Bản mệnh | Mỗi lá 13 đoạn, tổng 6.739.200 đoạn |
| Đại hạn | Mỗi lá 12 bước, tổng 80.870.400 đoạn |
| Lưu niên | Mỗi lá từ 1 đến 120 tuổi, tổng 808.704.000 đoạn |
| Cộng các mục trên | 896.313.600 đoạn luận giải |
| Lưu nguyệt, lưu nhật, lưu thời | Thêm 6.220.800 bản ghi chuyển cung |
| Tài liệu kèm | Giờ mặt trời thực của 35.050 địa điểm thuộc 241 quốc gia và vùng; bảng 64 quẻ dương trạch trong «Thiên Kỷ» |
| Tệp phát hành | 60 tệp hoa giáp, 3 tệp dữ liệu kèm, script truy vấn, danh mục, tệp kiểm, tổng 66 tệp |

JSONL gốc lớn 2.362.348.330.494 byte, khoảng 2,36 TB. Nên giải nén đến đâu đọc đến đó. Ví dụ sau khi cài [jq](https://jqlang.org/), xem bản ghi đầu của tệp Ất Sửu như sau.

```bash
zstd -dc --long=27 jiazi-01-yichou.jsonl.zst | head -n 1 | jq '{k, jzName, wxj, mingBranch, natalKeys: (.natal|keys), daxianSteps: (.daxian|length), liunianAges: (.liunian|length), flow12: (.flow12|length)}'
```

v3.2 điều chỉnh cách xử lý khi sao cát cùng cung gặp Hóa Kỵ, và bổ sung lời giải thích Văn Xương, Văn Khúc cùng Nhật Nguyệt Hóa Kỵ. Các tệp đã phát hành giữ nguyên nội dung lúc sinh.

</details>

<a name="轻量快速入门版百年本命-13-维解读数据集-v502026-12-12"></a>

<details>
<summary>Cách tải và các trường của bản nhẹ v5.0</summary>

[Tải gói cả các năm](https://github.com/Renhuai123/ziwei-doushu/releases/download/v5.0-1950-2050/ziwei-interp-v5-1950-2050-all.tar) hoặc tải riêng một năm. Ví dụ năm 1990; hãy chạy trong thư mục mới để không trộn tệp kiểm với bản khác.

```bash
gh release download v5.0-1950-2050 --repo Renhuai123/ziwei-doushu \
  -p "year-1990.jsonl.zst" -p "SHA256SUMS.txt"
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
zstd -d --long=27 year-1990.jsonl.zst
```

Mỗi dòng là một lá. Cả bộ 101 năm có 11.509.680 đoạn luận giải bản mệnh. Bản này lập theo chỉ số giờ địa chi, không hiệu chỉnh giờ mặt trời thực theo nơi sinh.

| Trường | Nghĩa |
|------|------|
| `k` | Mã dạng `YYYY-MM-DD-chỉ-số-giờ-giới-tính`, ví dụ `1990-01-01-0-male` |
| `y` / `m` / `d` | Ngày sinh dương lịch |
| `h` | Chỉ số giờ địa chi từ 0 đến 11; Tý là 0, Hợi là 11 |
| `g` | `male` / `female` |
| `ms` | Chính tinh đầu tiên của cung Mệnh; `null` nếu cung Mệnh không có chính tinh |
| `t` | Số chữ từng chiều |
| `c` | Toàn văn 13 chiều (Markdown): `overview` / `personality` / `love` / `career` / `wealth` / `health` / `family` / `children` / `move` / `friends` / `home` / `spirit` / `parents` |

</details>

<a name="二518-万命盘样本数据集"></a>
<a name="二新13-维解读数据集-v402026-10-15"></a>

<details>
<summary>Bản cũ và lỗi ngày của v3.0</summary>

| Bản | Phạm vi | Sau nén |
| --- | --- | ---: |
| [v6.0](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v6.0-all-humanity) | 1900–2099, 516.984 lá, có đại hạn và lưu niên | 30,16 GB |
| [v4.0](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v4.0-13d) | 1950–2026, luận giải bản mệnh của 674.976 lá | 161 MB |
| [v3.0](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v3.0-samples) | 1924–1983, 518.400 mẫu lấy 30 ngày mỗi tháng | 5,5 GB |

**Trước khi dùng v3.0, hãy lọc ngày không có thật.** Bản cũ cố định lấy ngày 1 đến 30 mỗi tháng, gồm cả 30 tháng 2 và 29 tháng 2 của năm không nhuận. Có 2.520 mẫu như vậy; nội dung trùng với các bản ghi đầu tháng 3. Bản cuối và v3.0 trùng tổng số, nhưng cách đánh mã và cách lấy mẫu khác nhau.

Sau khi tải ba phần và `SHA256SUMS.txt`, có thể ghép trên macOS hoặc Linux.

```bash
shasum -a 256 -c SHA256SUMS.txt --ignore-missing
cat ziwei-samples-v3-part*.zip.* > combined.zip
unzip combined.zip
```

| Trường | Nghĩa |
|------|------|
| `birthInfo.year` / `month` / `day` | Ngày sinh dương lịch, 1924–1983 (một hoa giáp), mỗi tháng lấy ngày 1–30 |
| `birthInfo.hour` | Chỉ số giờ địa chi từ 0 đến 11; Tý là 0, Sửu là 1, lần lượt đến Hợi là 11 |
| `birthInfo.gender` | `male` / `female` |
| `birthInfo.longitude` | Cố định 120 (120° Đông, không hiệu chỉnh giờ mặt trời thực theo từng nơi) |
| Tên tệp `YYYY-MM-DD-hHH-giới-tính.json` | `hHH` cũng là chỉ số giờ địa chi; ví dụ `h11` là giờ Hợi |

</details>

<a name="start"></a>

<a name="三快速开始"></a>

## Bắt đầu nhanh

Chỉ lập lá số tại máy thì chạy luôn ví dụ trong kho, không cần tải bộ dữ liệu hay cấu hình khóa. Nên dùng Node.js 22, cùng bản với [tích hợp liên tục](./.github/workflows/ci.yml).

```bash
git clone https://github.com/Renhuai123/ziwei-doushu.git
cd ziwei-doushu
npm ci
npm run dev
```

Mở [localhost:3000/chart](http://localhost:3000/chart), nhập ngày, giờ và nơi sinh. Sau khi có lá số, bấm một cung để xem chi tiết, hoặc chuyển bản mệnh, đại hạn và lưu niên.

<details>
<summary>Sửa mã xong thì kiểm tra thế nào?</summary>

Mở một terminal khác trong thư mục kho, kiểm tra kiểu trước, rồi chạy [bộ kiểm tra hồi quy lập lá số](./scripts/regression/).

```bash
npm run typecheck
npm test
```

Phần kiểm tra phủ ngày dương lịch, giờ mùa hè, Lập Xuân, tháng nhuận, biên giờ địa chi, sao và cách cục. Khi đẩy lên nhánh chính hoặc mở yêu cầu kéo, GitHub Actions chạy cùng các bước này.

</details>

<a name="engine"></a>

<a name="四排盘引擎"></a>

## Bộ máy lập lá số

Đọc [`chart-entry.ts`](./lib/ziwei/chart-entry.ts) để thấy thông tin sinh được truyền vào bộ máy thế nào, rồi đọc cách an sao trong [`algorithm.ts`](./lib/ziwei/algorithm.ts). Nếu cùng một thời điểm ra hai lá khác nhau, hãy kiểm nơi sinh, tháng nhuận và cách xử lý giờ Tý muộn.

| Chỗ cần đối | Mã liên quan |
| --- | --- |
| Giờ sinh | [Giờ mặt trời thực](./lib/ziwei/true-solar-time.ts) hiệu chỉnh theo chênh kinh độ và phương trình thời gian. Gặp [giờ mùa hè Trung Quốc](./lib/ziwei/dst-cn.ts), xác nhận số trên đồng hồ trước, rồi [đổi sang giờ chuẩn](./lib/ziwei/clock-adjust.ts). |
| Sang tháng và sang ngày | [Đổi lịch](./lib/ziwei/lunar-solar.ts) và [thiết lập lưu phái](./lib/ziwei/school-config.ts) xử lý tháng nhuận và giờ Tý muộn. Mặc định giờ Tý từ 23 giờ đến trước nửa đêm thuộc ngày hôm sau. |
| Sao và tứ hóa | [Bảng độ sáng](./lib/ziwei/school-data.ts) phân Miếu, Vượng, Đắc, Lợi, Bình, Bất, Hãm. [Tứ hóa](./lib/ziwei/sihua.ts) gồm năm sinh, đại hạn và lưu niên. |
| Cách cục và hợp bàn | [Cách cục](./lib/ziwei/patterns.ts) gồm Tử Phủ đồng cung, Nhật Nguyệt tịnh minh, Thất Sát triều đẩu, v.v. [Hợp bàn](./lib/ziwei/heming-knowledge.ts) có phần đối hai lá. |

<details>
<summary>Thêm mã nguồn và cổ thư</summary>

[Mã lập lá số](./lib/ziwei/) còn có [định nghĩa kiểu](./lib/ziwei/types.ts), [tọa độ thành phố](./lib/ziwei/cities.ts), [thập nhị thần sát](./lib/ziwei/shier-shen.ts), [lá số ví dụ](./lib/ziwei/famous.ts) và [bảng hằng số](./lib/ziwei/constants.ts). [Tư liệu sao](./lib/seo/) xếp theo mười bốn chính tinh và mười hai cung.

[Mục lục cổ thư](./lib/classics/data/) có [«Cốt Tủy Phú»](./lib/classics/data/gusuifu.ts), [«Tử Vi Đẩu Số Toàn Tập»](./lib/classics/data/quanji.ts) và [«Tử Vi Đẩu Số Toàn Thư»](./lib/classics/data/quanshu.ts).

</details>

<a name="quotes"></a>

<a name="五倪师天纪紫微斗数原话"></a>

## Lời gốc của thầy Ni trong «Thiên Kỷ · Tử Vi Đẩu Số»

[Tra lời gốc theo buổi giảng](./docs/tianji-ziwei/) gồm 14 buổi và 2 đoạn bổ sung, tổng 1.848 câu trích ngắn. Muốn tìm «Tử Vi tại Tý», xem [buổi 5 thượng](./docs/tianji-ziwei/5上.md). Muốn tìm «Sát Phá Lang», xem [buổi 13 thượng](./docs/tianji-ziwei/13上.md). Bấm thời gian cạnh mỗi mục để về đúng chỗ trên video gốc.

Khi nói về cha mẹ, anh chị em và con cái, thầy Ni cũng nhắc giới hạn của việc xét lục thân. Có thể nghe liền [so sánh các môn](https://www.bilibili.com/video/BV1KJsLekEfA?p=3&t=195), [xét lục thân](https://www.bilibili.com/video/BV1KJsLekEfA?p=3&t=1527) và [lời giải thích sau đó](https://www.bilibili.com/video/BV1KJsLekEfA?p=3&t=1543) ở buổi 2 thượng. Tài liệu khóa học chỉ để học và tham khảo.

<details>
<summary>Mở sơ đồ chủ đề từng buổi</summary>

[![Chủ đề từng buổi Tử Vi Đẩu Số trong Thiên Kỷ](./docs/tianji-ziwei/overview.png)](./docs/tianji-ziwei/)

</details>

<a name="五新160-万帧逐帧精读2026-11-13"></a>

<details>
<summary>Ghi chú từng khung đời đầu, lá số vẽ lại và cách sắp</summary>

[Bản thứ nhất](./research/nishi-video-reading/) sắp 17 tập, 1.604.675 khung hình theo phụ đề và hình. Gặp «ở đây», «cung này», phải xem hướng ngón tay, chữ trên bảng và lá số xuất hiện ngay sau. Chỗ camera không quay tới vẫn có thể không nhận ra.

- [Tóm tắt từng tập](./research/nishi-video-reading/summaries/) gồm 344 mục, có mốc video.
- [Ghi chú có hình](./research/nishi-video-reading/康奈尔笔记/) có 193 sơ đồ và 26 lá số vẽ lại. Hình vẽ lại có thể sai; khi trích hãy đối với lời trên lớp.
- [Nhật ký sắp](./research/nishi-video-reading/docs/工作记录.md), [script](./research/nishi-video-reading/scripts/) và [lời nhắc đời đầu](./research/nishi-video-reading/prompts/) nói lúc đó phụ đề, chữ bảng và hình được canh thế nào.

</details>

<a name="六界面是一份-demo"></a>

<a name="六示例界面"></a>

## Giao diện ví dụ

[Trang](./app/) và [thành phần](./components/) cho thấy cách nhập thông tin sinh, vẽ lá số và xem từng cung. Cũng có thể mở [trình đọc cổ thư](./app/library/) để tìm nguyên văn. Nếu chỉ muốn dùng trên trình duyệt, vào thẳng [Ouranic](https://ouranic.cn/?from=gh-readme).

<a name="scope"></a>
<a name="七开源边界什么不在里面"></a>

<a name="七开源范围"></a>

## Phạm vi mã nguồn mở

Kho này có bộ máy lập lá số, giao diện ví dụ, tư liệu cổ thư và ghi chú trên lớp. [Trang phát hành](https://github.com/Renhuai123/ziwei-doushu/releases) còn có dữ liệu luận giải đã sinh, tra được tại máy.

Kho đoán ngữ dùng trên mạng, lời nhắc luận giải AI, giao diện phía máy chủ, tài khoản và thanh toán, cấu hình triển khai đều chưa công bố. [`db-analysis.ts`](./lib/ziwei/db-analysis.ts) chỉ giữ cấu trúc cần cho ví dụ. Muốn dùng luận giải AI hoặc hỏi đáp hợp bàn thì tự triển khai `/api/interpret` và `/api/heming`.

<a name="contribute"></a>
<a name="八维护节奏与贡献"></a>

<a name="八参与校订与开发"></a>

## Tham gia chỉnh và phát triển

- **Ghi chú sai.** Trên [danh sách chờ kiểm](https://renhuai123.github.io/nishi-ziwei-biji/daijie/) bấm «bổ sung manh mối», viết rõ nghe được gì hoặc nét nào nhìn rõ hơn. Mục khác cũng có thể [phản hồi thẳng](https://github.com/Renhuai123/ziwei-doushu/issues/new/choose), kèm số tập và thời gian.
- **Lá số khác nhau.** Gửi một ví dụ tái hiện được, các tùy chọn đã chọn và kết quả mong đợi. Khi thảo luận công khai, hãy giấu thông tin cá nhân.
- **Gửi bản sửa.** Hoan nghênh bổ sung kiểm tra, tài liệu hoặc căn cứ lập lá số. Khi đổi quy tắc lập lá số, hãy kèm nguồn có thể đối chiếu. Xem [hướng dẫn đóng góp](./CONTRIBUTING.md).

<a name="license"></a>

<a name="九协议"></a>

## Giấy phép

| Nội dung | Cách dùng |
| --- | --- |
| [Mã](./LICENSE) | MIT. Giữ thông báo bản quyền và văn bản giấy phép. |
| Bộ dữ liệu | Bản cuối xem [danh mục phát hành](https://github.com/Renhuai123/ziwei-doushu/releases/download/final-edition/MANIFEST.json); các bản trước xem [giấy phép dữ liệu](./DATASET-LICENSE). Lời luận giải và cấu trúc dữ liệu dùng theo CC BY 4.0, có ghi nguồn. |
| [Ghi chú trên lớp](./research/nishi-video-reading-final/README.md#六版权与许可) | Chữ đã sắp xếp dùng CC BY 4.0; mã trong thư mục nghiên cứu dùng MIT. |
| [Lời gốc của thầy Ni](./docs/tianji-ziwei/LICENSE.md) | Dùng theo CC BY-NC-SA 4.0, chỉ cho mục đích phi thương mại. Lời gốc nằm trong bộ dữ liệu và ghi chú cũng không thuộc giấy phép dữ liệu thông thường. |
| Cổ thư và hình | Nguyên văn cổ thư thuộc phạm vi công cộng. Hình lớp học và phụ đề trong ảnh minh họa thuộc chủ sở hữu gốc; ảnh chụp chỉ để giới thiệu. |

Khi trích dẫn, ghi tác giả, phiên bản, liên kết nguồn và giấy phép tương ứng. Nếu đã sửa nội dung thì ghi rõ phần sửa. Tọa độ địa điểm của bản cuối lấy từ GeoNames; danh mục phát hành ghi riêng yêu cầu ghi nguồn của họ.

<a name="十关于与联系"></a>

## Giới thiệu và liên hệ

Khi «Thiên Kỷ» giảng dương trạch, thường phải vừa nghe vừa nhìn hình. [Tài liệu công bố lần này](https://github.com/Renhuai123/ziwei-doushu/releases/tag/final-edition) còn có bảng 64 quẻ dương trạch, ghép tám vai trong nhà với tám phương. Về sau, chúng tôi muốn người đọc từ một sơ đồ phương vị cũng tìm được quẻ và đoạn giảng tương ứng trên lớp.

Ví dụ lập lá số của Ouranic dùng TypeScript, Next.js, Tailwind CSS và Framer Motion. Lập lá số và tính lịch dùng [iztro](https://github.com/SylarLong/iztro) và lunar-javascript. Phiên bản phụ thuộc xem [package.json](./package.json).

[Thảo luận cách dùng](https://github.com/Renhuai123/ziwei-doushu/discussions) · [Báo lỗi](https://github.com/Renhuai123/ziwei-doushu/issues) · [Trang trong nước](https://ouranic.cn/?from=gh-readme) · [Trang quốc tế](https://ouranic.ai/?from=gh-readme)

Tìm «王多鱼AI» trên Xiaohongshu, Douyin, Xianyu hoặc X cũng thấy tin gần đây của dự án.

<a name="看图了解这项工程"></a>

<a name="walkthrough"></a>

### Một trang ghi chú được chỉnh thế nào

Dưới đây lấy trang P01 làm ví dụ. Ảnh chụp giữ nguyên lúc đang chỉnh; bấm hình để xem mục hiện tại.

**Tìm lời gốc trước.** Bên trái là câu hỏi, giữa là lời và thời gian, bên phải là hình lớp lúc đó. Đọc tới «ở đây» thì nhìn sang phải cùng hàng.

<p align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/biji/P01-Astra.html"><img src="./docs/final-showcase/cornell-notes.png" alt="Tìm lời gốc trước. Bên trái là câu hỏi, giữa là lời và thời gian, bên phải là hình lớp lúc đó." width="680"></a></p>

**Rồi so chữ trên bảng.** Hình trái vẽ các ô nối tiếp nhau; hình giữa và hình phải giữ vòng tròn. Khi đối bài gốc, chú ý nét nào vẽ trên bảng, nét nào được thêm lúc sắp ghi chú.

<p align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/zuizhong/P01.html#第17块"><img src="./docs/final-showcase/final-drawings.png" alt="So chữ trên bảng. Hình trái là các ô nối tiếp; hình giữa và phải giữ vòng tròn." width="780"></a></p>

**Phóng một nét.** Bản cũ xếp mũi tên dưới «Hậu Xuất» vào chỗ còn nghi. Sau khi đối hình mới thấy đầu mũi tên là một cung nhạt, còn một khe với nét đầu của chữ «Nghĩa».

<p align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/daijie/#P01-块16-说法11"><img src="./docs/final-showcase/open-questions.png" alt="Phóng một nét. Đầu mũi tên là một cung nhạt, còn một khe với nét đầu của chữ Nghĩa." width="650"></a></p>

**Cuối cùng xem lại cả tập.** Bảng này liệt kê thời gian, câu trích và số mục của từng bản ghi. Dùng nó để tìm chỗ đáng xem lại. Số mục chỉ nói mỗi bên ghi được bao nhiêu.

<p align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01.html"><img src="./docs/final-showcase/three-models-glance.png" alt="Xem lại cả tập. Bảng liệt kê thời gian, câu trích và số mục của từng bản ghi." width="740"></a></p>

<a name="gallery"></a>

### Ba bản ghi, 80 nhóm hình đối chiếu

Nhóm [tam phương tứ chính](#reading-example) ở trên là nhóm đầu. Dưới đây xem thêm 11 nhóm; 68 nhóm còn lại xếp theo tập. **Các hình trên cùng một hàng lấy từ cùng một đoạn giảng.** Bấm hình để xem phụ đề, hình và bản thảo lúc đó. Hình vẽ lại chỉ để đối; chi tiết lấy video làm chuẩn.

[Chọn hình theo tập](#all-episodes) · [16 hình vẽ lại đời đầu](#sketches) · [Xem ví dụ trang ghi chú](#walkthrough) · [Về cập nhật lần này](#latest)

#### Nhận cung trước, rồi xem nét nối

Hai nhóm đầu: tìm cung Mệnh trước, rồi tìm cung đối. Hai nhóm sau chuyển sang sao; chú ý khác nhau giữa sao vẽ ở hai ô kề và sao hội cách cung.

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-09.html"><b>Cung Mệnh xét kèm ba cung</b></a>　<sub>P03 · 12:52–14:25</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Astra/%E5%9D%9709-1.svg" alt="Cung Mệnh xét kèm ba cung · P03 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Kimi/%E5%9D%9709-1.svg" alt="Cung Mệnh xét kèm ba cung · P03 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-DeepSeek/%E5%9D%9709-1.svg" alt="Cung Mệnh xét kèm ba cung · P03 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-07.html"><b>Mệnh tại Dậu, tam phương tứ chính</b></a>　<sub>P15 · 10:33–12:56</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Astra/%E5%9D%9707-1.svg" alt="Mệnh tại Dậu, tam phương tứ chính · P15 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Kimi/%E5%9D%9707-1.svg" alt="Mệnh tại Dậu, tam phương tứ chính · P15 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-DeepSeek/%E5%9D%9707-1.svg" alt="Mệnh tại Dậu, tam phương tứ chính · P15 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-12.html"><b>Nhật Nguyệt giáp Tài</b></a>　<sub>P07 · 17:19–19:21</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-12.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Astra/%E5%9D%9712-1.svg" alt="Nhật Nguyệt giáp Tài · P07 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-12.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Kimi/%E5%9D%9712-1.svg" alt="Nhật Nguyệt giáp Tài · P07 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-12.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-DeepSeek/%E5%9D%9712-1.svg" alt="Nhật Nguyệt giáp Tài · P07 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-02.html"><b>Cự Nhật hội Mệnh</b></a>　<sub>P15 · 01:53–03:21</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Astra/%E5%9D%9702-2.svg" alt="Cự Nhật hội Mệnh · P15 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Kimi/%E5%9D%9702-1.svg" alt="Cự Nhật hội Mệnh · P15 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-DeepSeek/%E5%9D%9702-1.svg" alt="Cự Nhật hội Mệnh · P15 · DeepSeek" width="100%"></a></td>
</tr>
</table>

#### Số, sao và tứ hóa

Khi xem «Thủy nhị cục khởi đại hạn», hãy tìm hai khoảng tuổi 2–11 và 12–21. Có bản viết số vào ô cung, có bản vẽ thành trục thời gian.

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-24.html"><b>Thủy nhị cục khởi đại hạn</b></a>　<sub>P07 · 36:41–37:50</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Astra/%E5%9D%9724-1.svg" alt="Thủy nhị cục khởi đại hạn · P07 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Kimi/%E5%9D%9724-1.svg" alt="Thủy nhị cục khởi đại hạn · P07 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-DeepSeek/%E5%9D%9724-1.svg" alt="Thủy nhị cục khởi đại hạn · P07 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-15.html"><b>Văn Xương gặp Hóa Kỵ</b></a>　<sub>P07 · 22:05–23:32</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Astra/%E5%9D%9715-1.svg" alt="Văn Xương gặp Hóa Kỵ · P07 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Kimi/%E5%9D%9715-1.svg" alt="Văn Xương gặp Hóa Kỵ · P07 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-DeepSeek/%E5%9D%9715-1.svg" alt="Văn Xương gặp Hóa Kỵ · P07 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-08.html"><b>Khoa Quyền Lộc tam hội</b></a>　<sub>P25 · 09:45–10:56</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Astra/%E5%9D%9708-1.svg" alt="Khoa Quyền Lộc tam hội · P25 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Kimi/%E5%9D%9708-1.svg" alt="Khoa Quyền Lộc tam hội · P25 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-DeepSeek/%E5%9D%9708-1.svg" alt="Khoa Quyền Lộc tam hội · P25 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-01.html"><b>Nhật lệ trung thiên</b></a>　<sub>P15 · 00:00–01:53</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-01.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Astra/%E5%9D%9701-1.svg" alt="Nhật lệ trung thiên · P15 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-01.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Kimi/%E5%9D%9701-1.svg" alt="Nhật lệ trung thiên · P15 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-01.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-DeepSeek/%E5%9D%9701-1.svg" alt="Nhật lệ trung thiên · P15 · DeepSeek" width="100%"></a></td>
</tr>
</table>

#### Cử chỉ, phương vị và ví dụ trên lớp

Cùng một bàn tay có thể vẽ theo vị trí ngón, hoặc tách thành cửu cung. Nhóm cuối: đi theo mũi tên để thấy lốc xoáy đi qua ba nhà theo thứ tự nào.

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-15.html"><b>Lục Nhâm bấm tay</b></a>　<sub>P25 · 19:00–21:03</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Astra/%E5%9D%9715-1.svg" alt="Lục Nhâm bấm tay · P25 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Kimi/%E5%9D%9715-1.svg" alt="Lục Nhâm bấm tay · P25 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-DeepSeek/%E5%9D%9715-1.svg" alt="Lục Nhâm bấm tay · P25 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-24.html"><b>Minh đường hậu thiên bát quái trên lòng bàn tay</b></a>　<sub>P29 · 33:42–35:06</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Astra/%E5%9D%9724-1.svg" alt="Minh đường hậu thiên bát quái trên lòng bàn tay · P29 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Kimi/%E5%9D%9724-1.svg" alt="Minh đường hậu thiên bát quái trên lòng bàn tay · P29 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-DeepSeek/%E5%9D%9724-1.svg" alt="Minh đường hậu thiên bát quái trên lòng bàn tay · P29 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-13.html"><b>Ví dụ lốc xoáy qua ba nhà</b></a>　<sub>P19 · 18:41–20:24</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-13.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Astra/%E5%9D%9713-1.svg" alt="Ví dụ lốc xoáy qua ba nhà · P19 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-13.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Kimi/%E5%9D%9713-1.svg" alt="Ví dụ lốc xoáy qua ba nhà · P19 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-13.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-DeepSeek/%E5%9D%9713-2.svg" alt="Ví dụ lốc xoáy qua ba nhà · P19 · DeepSeek" width="100%"></a></td>
</tr>
</table>

<a name="all-episodes"></a>

#### 68 nhóm còn lại, tra theo tập

<details>
<summary>P01 / P03　Ví dụ trên lớp và mười hai cung · 10 nhóm</summary>

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-08.html"><b>Hình con rùa rõ hơn chữ</b></a>　<sub>P01 · 07:03–07:51</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Astra/%E5%9D%9708-1.svg" alt="Hình con rùa rõ hơn chữ · P01 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Kimi/%E5%9D%9708-1.svg" alt="Hình con rùa rõ hơn chữ · P01 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-DeepSeek/%E5%9D%9708-1.svg" alt="Hình con rùa rõ hơn chữ · P01 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-11.html"><b>Cùng tên cùng số nét để nghiệm tên</b></a>　<sub>P01 · 09:40–10:33</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-11.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Astra/%E5%9D%9711-1.svg" alt="Cùng tên cùng số nét để nghiệm tên · P01 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-11.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Kimi/%E5%9D%9711-1.svg" alt="Cùng tên cùng số nét để nghiệm tên · P01 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-11.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-DeepSeek/%E5%9D%9711-1.svg" alt="Cùng tên cùng số nét để nghiệm tên · P01 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-14.html"><b>Trộm cũng có đạo</b></a>　<sub>P01 · 12:14–13:30</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Astra/%E5%9D%9714-1.svg" alt="Trộm cũng có đạo · P01 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Kimi/%E5%9D%9714-1.svg" alt="Trộm cũng có đạo · P01 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-DeepSeek/%E5%9D%9714-1.svg" alt="Trộm cũng có đạo · P01 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-23.html"><b>Trần Bình được tiến cử rồi gặp gièm pha</b></a>　<sub>P01 · 22:00–23:01</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Astra/%E5%9D%9723-1.svg" alt="Trần Bình được tiến cử rồi gặp gièm pha · P01 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Kimi/%E5%9D%9723-1.svg" alt="Trần Bình được tiến cử rồi gặp gièm pha · P01 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-DeepSeek/%E5%9D%9723-1.svg" alt="Trần Bình được tiến cử rồi gặp gièm pha · P01 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-33.html"><b>Xem số xếp vào thiên văn</b></a>　<sub>P01 · 30:48–31:56</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-33.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Astra/%E5%9D%9733-1.svg" alt="Xem số xếp vào thiên văn · P01 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-33.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Kimi/%E5%9D%9733-1.svg" alt="Xem số xếp vào thiên văn · P01 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-33.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-DeepSeek/%E5%9D%9733-1.svg" alt="Xem số xếp vào thiên văn · P01 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-34.html"><b>Mua bể cá, hình và thần</b></a>　<sub>P01 · 31:56–32:39</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Astra/%E5%9D%9734-1.svg" alt="Mua bể cá, hình và thần · P01 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-Kimi/%E5%9D%9734-1.svg" alt="Mua bể cá, hình và thần · P01 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P01-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P01-DeepSeek/%E5%9D%9734-1.svg" alt="Mua bể cá, hình và thần · P01 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-17.html"><b>Cung Huynh Đệ Hóa Kỵ, xem tướng mày</b></a>　<sub>P03 · 26:13–28:06</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Astra/%E5%9D%9717-2.svg" alt="Cung Huynh Đệ Hóa Kỵ, xem tướng mày · P03 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Kimi/%E5%9D%9717-1.svg" alt="Cung Huynh Đệ Hóa Kỵ, xem tướng mày · P03 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-DeepSeek/%E5%9D%9717-2.svg" alt="Cung Huynh Đệ Hóa Kỵ, xem tướng mày · P03 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-32.html"><b>Cung Thìn Hóa Kỵ lấy dạ dày</b></a>　<sub>P03 · 50:12–51:58</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Astra/%E5%9D%9732-2.svg" alt="Cung Thìn Hóa Kỵ lấy dạ dày · P03 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Kimi/%E5%9D%9732-1.svg" alt="Cung Thìn Hóa Kỵ lấy dạ dày · P03 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-DeepSeek/%E5%9D%9732-2.svg" alt="Cung Thìn Hóa Kỵ lấy dạ dày · P03 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-39.html"><b>Lời nói và tướng mắt để nhận kẻ tiểu nhân</b></a>　<sub>P03 · 62:30–64:31</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-39.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Astra/%E5%9D%9739-1.svg" alt="Lời nói và tướng mắt để nhận kẻ tiểu nhân · P03 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-39.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Kimi/%E5%9D%9739-1.svg" alt="Lời nói và tướng mắt để nhận kẻ tiểu nhân · P03 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-39.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-DeepSeek/%E5%9D%9739-1.svg" alt="Lời nói và tướng mắt để nhận kẻ tiểu nhân · P03 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-41.html"><b>Điền Trạch xem tổ nghiệp và tài sản tự tạo</b></a>　<sub>P03 · 66:18–67:59</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-41.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Astra/%E5%9D%9741-1.svg" alt="Điền Trạch xem tổ nghiệp và tài sản tự tạo · P03 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-41.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-Kimi/%E5%9D%9741-1.svg" alt="Điền Trạch xem tổ nghiệp và tài sản tự tạo · P03 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P03-41.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P03-DeepSeek/%E5%9D%9741-2.svg" alt="Điền Trạch xem tổ nghiệp và tài sản tự tạo · P03 · DeepSeek" width="100%"></a></td>
</tr>
</table>

</details>

<details>
<summary>P05 / P07 / P09　Tử Vi, Tham Lang và Nhật Nguyệt · 11 nhóm</summary>

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-03.html"><b>Vân thiên trụ chủ Khoa</b></a>　<sub>P05 · 02:58–04:41</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Astra/%E5%9D%9703-1.svg" alt="Vân thiên trụ chủ Khoa · P05 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Kimi/%E5%9D%9703-1.svg" alt="Vân thiên trụ chủ Khoa · P05 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-DeepSeek/%E5%9D%9703-1.svg" alt="Vân thiên trụ chủ Khoa · P05 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-08.html"><b>Mũi sư tử và mũi huyền đảm</b></a>　<sub>P05 · 11:12–12:53</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Astra/%E5%9D%9708-1.svg" alt="Mũi sư tử và mũi huyền đảm · P05 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Kimi/%E5%9D%9708-2.svg" alt="Mũi sư tử và mũi huyền đảm · P05 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-08.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-DeepSeek/%E5%9D%9708-2.svg" alt="Mũi sư tử và mũi huyền đảm · P05 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-19.html"><b>Tử Vi cô đế</b></a>　<sub>P05 · 29:08–30:37</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Astra/%E5%9D%9719-1.svg" alt="Tử Vi cô đế · P05 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Kimi/%E5%9D%9719-1.svg" alt="Tử Vi cô đế · P05 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-DeepSeek/%E5%9D%9719-1.svg" alt="Tử Vi cô đế · P05 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-21.html"><b>Mệnh tốt không bằng hạn tốt</b></a>　<sub>P05 · 32:08–33:49</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-21.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Astra/%E5%9D%9721-1.svg" alt="Mệnh tốt không bằng hạn tốt · P05 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-21.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-Kimi/%E5%9D%9721-2.svg" alt="Mệnh tốt không bằng hạn tốt · P05 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P05-21.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P05-DeepSeek/%E5%9D%9721-1.svg" alt="Mệnh tốt không bằng hạn tốt · P05 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-09.html"><b>Vân trên lông mày trái</b></a>　<sub>P07 · 12:24–14:04</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Astra/%E5%9D%9709-1.svg" alt="Vân trên lông mày trái · P07 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-Kimi/%E5%9D%9709-1.svg" alt="Vân trên lông mày trái · P07 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P07-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P07-DeepSeek/%E5%9D%9709-1.svg" alt="Vân trên lông mày trái · P07 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-02.html"><b>Tử Vi tại Tý, Tham Lang nhập Mệnh</b></a>　<sub>P09 · 01:19–03:00</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Astra/%E5%9D%9702-1.svg" alt="Tử Vi tại Tý, Tham Lang nhập Mệnh · P09 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Kimi/%E5%9D%9702-1.svg" alt="Tử Vi tại Tý, Tham Lang nhập Mệnh · P09 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-DeepSeek/%E5%9D%9702-1.svg" alt="Tử Vi tại Tý, Tham Lang nhập Mệnh · P09 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-16.html"><b>Nhật Nguyệt phản bối khắc cha mẹ</b></a>　<sub>P09 · 21:01–22:20</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-16.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Astra/%E5%9D%9716-1.svg" alt="Nhật Nguyệt phản bối khắc cha mẹ · P09 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-16.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Kimi/%E5%9D%9716-1.svg" alt="Nhật Nguyệt phản bối khắc cha mẹ · P09 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-16.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-DeepSeek/%E5%9D%9716-1.svg" alt="Nhật Nguyệt phản bối khắc cha mẹ · P09 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-22.html"><b>Cung Tử Nữ không sao, đoán không con</b></a>　<sub>P09 · 28:29–29:45</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-22.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Astra/%E5%9D%9722-1.svg" alt="Cung Tử Nữ không sao, đoán không con · P09 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-22.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Kimi/%E5%9D%9722-1.svg" alt="Cung Tử Nữ không sao, đoán không con · P09 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-22.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-DeepSeek/%E5%9D%9722-1.svg" alt="Cung Tử Nữ không sao, đoán không con · P09 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-23.html"><b>Mười hai cung trên mặt</b></a>　<sub>P09 · 29:46–31:23</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Astra/%E5%9D%9723-2.svg" alt="Mười hai cung trên mặt · P09 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Kimi/%E5%9D%9723-2.svg" alt="Mười hai cung trên mặt · P09 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-DeepSeek/%E5%9D%9723-1.svg" alt="Mười hai cung trên mặt · P09 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-31.html"><b>Vân đuôi mắt xem vợ chồng</b></a>　<sub>P09 · 43:12–44:55</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-31.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Astra/%E5%9D%9731-1.svg" alt="Vân đuôi mắt xem vợ chồng · P09 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-31.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Kimi/%E5%9D%9731-1.svg" alt="Vân đuôi mắt xem vợ chồng · P09 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-31.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-DeepSeek/%E5%9D%9731-1.svg" alt="Vân đuôi mắt xem vợ chồng · P09 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-34.html"><b>Phương bếp lấy tượng</b></a>　<sub>P09 · 48:09–49:22</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Astra/%E5%9D%9734-1.svg" alt="Phương bếp lấy tượng · P09 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-Kimi/%E5%9D%9734-1.svg" alt="Phương bếp lấy tượng · P09 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P09-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P09-DeepSeek/%E5%9D%9734-1.svg" alt="Phương bếp lấy tượng · P09 · DeepSeek" width="100%"></a></td>
</tr>
</table>

</details>

<details>
<summary>P11 / P13　Cách cục và tổ hợp sao · 12 nhóm</summary>

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-03.html"><b>Bán không chiết sí</b></a>　<sub>P11 · 03:32–05:06</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Astra/%E5%9D%9703-1.svg" alt="Bán không chiết sí · P11 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Kimi/%E5%9D%9703-1.svg" alt="Bán không chiết sí · P11 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-DeepSeek/%E5%9D%9703-1.svg" alt="Bán không chiết sí · P11 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-12.html"><b>Lo hại phổi, nghĩ hại tỳ</b></a>　<sub>P11 · 17:12–18:43</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-12.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Astra/%E5%9D%9712-1.svg" alt="Lo hại phổi, nghĩ hại tỳ · P11 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-12.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Kimi/%E5%9D%9712-1.svg" alt="Lo hại phổi, nghĩ hại tỳ · P11 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-12.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-DeepSeek/%E5%9D%9712-1.svg" alt="Lo hại phổi, nghĩ hại tỳ · P11 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-14.html"><b>Phòng khách chủ sinh ly</b></a>　<sub>P11 · 20:24–21:50</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Astra/%E5%9D%9714-1.svg" alt="Phòng khách chủ sinh ly · P11 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Kimi/%E5%9D%9714-1.svg" alt="Phòng khách chủ sinh ly · P11 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-DeepSeek/%E5%9D%9714-1.svg" alt="Phòng khách chủ sinh ly · P11 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-18.html"><b>Ba lời phê khi Vũ Sát hội</b></a>　<sub>P11 · 25:50–27:38</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-18.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Astra/%E5%9D%9718-1.svg" alt="Ba lời phê khi Vũ Sát hội · P11 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-18.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Kimi/%E5%9D%9718-1.svg" alt="Ba lời phê khi Vũ Sát hội · P11 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-18.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-DeepSeek/%E5%9D%9718-1.svg" alt="Ba lời phê khi Vũ Sát hội · P11 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-25.html"><b>Hợp bát tự không phải là bát tự hợp</b></a>　<sub>P11 · 35:55–37:14</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Astra/%E5%9D%9725-2.svg" alt="Hợp bát tự không phải là bát tự hợp · P11 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Kimi/%E5%9D%9725-1.svg" alt="Hợp bát tự không phải là bát tự hợp · P11 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-DeepSeek/%E5%9D%9725-1.svg" alt="Hợp bát tự không phải là bát tự hợp · P11 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-26.html"><b>Mẫu tử hợp</b></a>　<sub>P11 · 37:14–38:31</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-26.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Astra/%E5%9D%9726-2.svg" alt="Mẫu tử hợp · P11 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-26.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-Kimi/%E5%9D%9726-2.svg" alt="Mẫu tử hợp · P11 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P11-26.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P11-DeepSeek/%E5%9D%9726-1.svg" alt="Mẫu tử hợp · P11 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-02.html"><b>Thiên thương địa khố</b></a>　<sub>P13 · 01:49–03:19</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Astra/%E5%9D%9702-2.svg" alt="Thiên thương địa khố · P13 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Kimi/%E5%9D%9702-2.svg" alt="Thiên thương địa khố · P13 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-02.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-DeepSeek/%E5%9D%9702-2.svg" alt="Thiên thương địa khố · P13 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-15.html"><b>Mũi như cửa bếp</b></a>　<sub>P13 · 19:08–20:23</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Astra/%E5%9D%9715-1.svg" alt="Mũi như cửa bếp · P13 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Kimi/%E5%9D%9715-1.svg" alt="Mũi như cửa bếp · P13 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-DeepSeek/%E5%9D%9715-1.svg" alt="Mũi như cửa bếp · P13 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-17.html"><b>Hùng tú triều nguyên</b></a>　<sub>P13 · 21:26–23:23</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Astra/%E5%9D%9717-1.svg" alt="Hùng tú triều nguyên · P13 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Kimi/%E5%9D%9717-1.svg" alt="Hùng tú triều nguyên · P13 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-DeepSeek/%E5%9D%9717-1.svg" alt="Hùng tú triều nguyên · P13 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-34.html"><b>Liêm Tham cùng hãm cung Hợi</b></a>　<sub>P13 · 46:44–48:20</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Astra/%E5%9D%9734-2.svg" alt="Liêm Tham cùng hãm cung Hợi · P13 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Kimi/%E5%9D%9734-2.svg" alt="Liêm Tham cùng hãm cung Hợi · P13 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-34.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-DeepSeek/%E5%9D%9734-2.svg" alt="Liêm Tham cùng hãm cung Hợi · P13 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-38.html"><b>Vũ Khúc Thất Sát, họa binh</b></a>　<sub>P13 · 51:54–53:07</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-38.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Astra/%E5%9D%9738-2.svg" alt="Vũ Khúc Thất Sát, họa binh · P13 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-38.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Kimi/%E5%9D%9738-2.svg" alt="Vũ Khúc Thất Sát, họa binh · P13 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-38.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-DeepSeek/%E5%9D%9738-2.svg" alt="Vũ Khúc Thất Sát, họa binh · P13 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-39.html"><b>Anh tinh nhập miếu</b></a>　<sub>P13 · 53:07–54:37</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-39.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Astra/%E5%9D%9739-2.svg" alt="Anh tinh nhập miếu · P13 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-39.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-Kimi/%E5%9D%9739-2.svg" alt="Anh tinh nhập miếu · P13 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P13-39.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P13-DeepSeek/%E5%9D%9739-1.svg" alt="Anh tinh nhập miếu · P13 · DeepSeek" width="100%"></a></td>
</tr>
</table>

</details>

<details>
<summary>P15 / P17 / P19　Cung, tướng mặt và lá ví dụ · 10 nhóm</summary>

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-04.html"><b>Địa Kiếp độc thủ</b></a>　<sub>P15 · 05:08–06:36</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-04.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Astra/%E5%9D%9704-1.svg" alt="Địa Kiếp độc thủ · P15 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-04.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Kimi/%E5%9D%9704-1.svg" alt="Địa Kiếp độc thủ · P15 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-04.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-DeepSeek/%E5%9D%9704-1.svg" alt="Địa Kiếp độc thủ · P15 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-32.html"><b>Cung Huynh Đệ xem mày</b></a>　<sub>P15 · 44:28–46:02</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Astra/%E5%9D%9732-1.svg" alt="Cung Huynh Đệ xem mày · P15 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Kimi/%E5%9D%9732-1.svg" alt="Cung Huynh Đệ xem mày · P15 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-DeepSeek/%E5%9D%9732-1.svg" alt="Cung Huynh Đệ xem mày · P15 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-35.html"><b>Vân đuôi mắt đoán sinh ly tử biệt</b></a>　<sub>P15 · 49:38–50:45</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-35.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Astra/%E5%9D%9735-2.svg" alt="Vân đuôi mắt đoán sinh ly tử biệt · P15 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-35.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-Kimi/%E5%9D%9735-1.svg" alt="Vân đuôi mắt đoán sinh ly tử biệt · P15 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P15-35.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P15-DeepSeek/%E5%9D%9735-1.svg" alt="Vân đuôi mắt đoán sinh ly tử biệt · P15 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-11.html"><b>Hồng Loan rơi cung, xem hôn đầu</b></a>　<sub>P17 · 14:49–16:09</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-11.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Astra/%E5%9D%9711-1.svg" alt="Hồng Loan rơi cung, xem hôn đầu · P17 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-11.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Kimi/%E5%9D%9711-2.svg" alt="Hồng Loan rơi cung, xem hôn đầu · P17 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-11.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-DeepSeek/%E5%9D%9711-2.svg" alt="Hồng Loan rơi cung, xem hôn đầu · P17 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-14.html"><b>Sinh tử một đường</b></a>　<sub>P17 · 18:48–20:05</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Astra/%E5%9D%9714-1.svg" alt="Sinh tử một đường · P17 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Kimi/%E5%9D%9714-1.svg" alt="Sinh tử một đường · P17 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-DeepSeek/%E5%9D%9714-1.svg" alt="Sinh tử một đường · P17 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-23.html"><b>Chọn năm có thai, ba lá cùng cách</b></a>　<sub>P17 · 31:48–32:58</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Astra/%E5%9D%9723-1.svg" alt="Chọn năm có thai, ba lá cùng cách · P17 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Kimi/%E5%9D%9723-1.svg" alt="Chọn năm có thai, ba lá cùng cách · P17 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-DeepSeek/%E5%9D%9723-1.svg" alt="Chọn năm có thai, ba lá cùng cách · P17 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-24.html"><b>Trung đình ngắn, tướng mất vợ hoặc chồng</b></a>　<sub>P17 · 32:58–35:13</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Astra/%E5%9D%9724-1.svg" alt="Trung đình ngắn, tướng mất vợ hoặc chồng · P17 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-Kimi/%E5%9D%9724-1.svg" alt="Trung đình ngắn, tướng mất vợ hoặc chồng · P17 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P17-24.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P17-DeepSeek/%E5%9D%9724-1.svg" alt="Trung đình ngắn, tướng mất vợ hoặc chồng · P17 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-05.html"><b>Nốt đen gian môn lúc 33 tuổi</b></a>　<sub>P19 · 07:21–08:34</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Astra/%E5%9D%9705-1.svg" alt="Nốt đen gian môn lúc 33 tuổi · P19 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Kimi/%E5%9D%9705-1.svg" alt="Nốt đen gian môn lúc 33 tuổi · P19 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-DeepSeek/%E5%9D%9705-1.svg" alt="Nốt đen gian môn lúc 33 tuổi · P19 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-20.html"><b>Cả nhà đọc quẻ, con thứ thuộc Khảm</b></a>　<sub>P19 · 30:37–32:02</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-20.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Astra/%E5%9D%9720-2.svg" alt="Cả nhà đọc quẻ, con thứ thuộc Khảm · P19 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-20.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Kimi/%E5%9D%9720-2.svg" alt="Cả nhà đọc quẻ, con thứ thuộc Khảm · P19 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-20.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-DeepSeek/%E5%9D%9720-2.svg" alt="Cả nhà đọc quẻ, con thứ thuộc Khảm · P19 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-27.html"><b>Tướng quan, chân tóc cao, mắt dài nhỏ</b></a>　<sub>P19 · 41:12–42:36</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-27.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Astra/%E5%9D%9727-2.svg" alt="Tướng quan, chân tóc cao, mắt dài nhỏ · P19 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-27.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-Kimi/%E5%9D%9727-2.svg" alt="Tướng quan, chân tóc cao, mắt dài nhỏ · P19 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P19-27.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P19-DeepSeek/%E5%9D%9727-2.svg" alt="Tướng quan, chân tóc cao, mắt dài nhỏ · P19 · DeepSeek" width="100%"></a></td>
</tr>
</table>

</details>

<details>
<summary>P21 / P23 / P25　Lá số và sơ đồ nhà · 10 nhóm</summary>

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-06.html"><b>Đại hạn đầu định tại chỗ</b></a>　<sub>P21 · 07:19–08:38</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-06.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Astra/%E5%9D%9706-1.svg" alt="Đại hạn đầu định tại chỗ · P21 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-06.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Kimi/%E5%9D%9706-1.svg" alt="Đại hạn đầu định tại chỗ · P21 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-06.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-DeepSeek/%E5%9D%9706-1.svg" alt="Đại hạn đầu định tại chỗ · P21 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-09.html"><b>Cách Cự Nhật, nam nữ xét khác nhau</b></a>　<sub>P21 · 11:39–13:18</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Astra/%E5%9D%9709-2.svg" alt="Cách Cự Nhật, nam nữ xét khác nhau · P21 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Kimi/%E5%9D%9709-2.svg" alt="Cách Cự Nhật, nam nữ xét khác nhau · P21 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-DeepSeek/%E5%9D%9709-2.svg" alt="Cách Cự Nhật, nam nữ xét khác nhau · P21 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-13.html"><b>Thất Sát Thiên Mã bàn về con trai</b></a>　<sub>P21 · 17:15–18:38</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-13.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Astra/%E5%9D%9713-1.svg" alt="Thất Sát Thiên Mã bàn về con trai · P21 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-13.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Kimi/%E5%9D%9713-1.svg" alt="Thất Sát Thiên Mã bàn về con trai · P21 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-13.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-DeepSeek/%E5%9D%9713-1.svg" alt="Thất Sát Thiên Mã bàn về con trai · P21 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-32.html"><b>Tam đình hạ đình quá ngắn</b></a>　<sub>P21 · 42:57–44:32</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Astra/%E5%9D%9732-1.svg" alt="Tam đình hạ đình quá ngắn · P21 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-Kimi/%E5%9D%9732-1.svg" alt="Tam đình hạ đình quá ngắn · P21 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P21-32.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P21-DeepSeek/%E5%9D%9732-1.svg" alt="Tam đình hạ đình quá ngắn · P21 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-03.html"><b>Mày cao, đoán cha mẹ mất trước</b></a>　<sub>P23 · 02:59–04:22</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Astra/%E5%9D%9703-1.svg" alt="Mày cao, đoán cha mẹ mất trước · P23 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Kimi/%E5%9D%9703-1.svg" alt="Mày cao, đoán cha mẹ mất trước · P23 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-DeepSeek/%E5%9D%9703-1.svg" alt="Mày cao, đoán cha mẹ mất trước · P23 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-17.html"><b>Hai sơ đồ nhà trước và sau lúc tử biệt</b></a>　<sub>P23 · 21:19–22:37</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Astra/%E5%9D%9717-1.svg" alt="Hai sơ đồ nhà trước và sau lúc tử biệt · P23 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Kimi/%E5%9D%9717-1.svg" alt="Hai sơ đồ nhà trước và sau lúc tử biệt · P23 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-DeepSeek/%E5%9D%9717-1.svg" alt="Hai sơ đồ nhà trước và sau lúc tử biệt · P23 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-19.html"><b>Đại hạn và tiểu hạn gặp Tật Ách</b></a>　<sub>P23 · 23:48–25:32</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Astra/%E5%9D%9719-1.svg" alt="Đại hạn và tiểu hạn gặp Tật Ách · P23 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Kimi/%E5%9D%9719-1.svg" alt="Đại hạn và tiểu hạn gặp Tật Ách · P23 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-DeepSeek/%E5%9D%9719-1.svg" alt="Đại hạn và tiểu hạn gặp Tật Ách · P23 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-25.html"><b>Lỗ mũi lộ, phá tổ nghiệp</b></a>　<sub>P23 · 32:22–33:50</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Astra/%E5%9D%9725-1.svg" alt="Lỗ mũi lộ, phá tổ nghiệp · P23 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-Kimi/%E5%9D%9725-2.svg" alt="Lỗ mũi lộ, phá tổ nghiệp · P23 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P23-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P23-DeepSeek/%E5%9D%9725-3.svg" alt="Lỗ mũi lộ, phá tổ nghiệp · P23 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-07.html"><b>Sơn lâm xem tổ nghiệp</b></a>　<sub>P25 · 08:08–09:45</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Astra/%E5%9D%9707-1.svg" alt="Sơn lâm xem tổ nghiệp · P25 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Kimi/%E5%9D%9707-1.svg" alt="Sơn lâm xem tổ nghiệp · P25 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-DeepSeek/%E5%9D%9707-1.svg" alt="Sơn lâm xem tổ nghiệp · P25 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-25.html"><b>Mệnh nữ mạnh, vợ kiêm việc của chồng</b></a>　<sub>P25 · 33:41–35:01</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Astra/%E5%9D%9725-1.svg" alt="Mệnh nữ mạnh, vợ kiêm việc của chồng · P25 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-Kimi/%E5%9D%9725-1.svg" alt="Mệnh nữ mạnh, vợ kiêm việc của chồng · P25 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P25-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P25-DeepSeek/%E5%9D%9725-1.svg" alt="Mệnh nữ mạnh, vợ kiêm việc của chồng · P25 · DeepSeek" width="100%"></a></td>
</tr>
</table>

</details>

<details>
<summary>P27 / P29　Phương vị, tướng mày và Loan Hỷ · 7 nhóm</summary>

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-14.html"><b>Dương trạch dựng hình, định bốn phương</b></a>　<sub>P27 · 17:13–18:28</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Astra/%E5%9D%9714-2.svg" alt="Dương trạch dựng hình, định bốn phương · P27 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Kimi/%E5%9D%9714-1.svg" alt="Dương trạch dựng hình, định bốn phương · P27 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-14.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-DeepSeek/%E5%9D%9714-1.svg" alt="Dương trạch dựng hình, định bốn phương · P27 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-21.html"><b>Dưới mắt, trái con trai phải con gái</b></a>　<sub>P27 · 25:46–26:57</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-21.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Astra/%E5%9D%9721-2.svg" alt="Dưới mắt, trái con trai phải con gái · P27 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-21.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Kimi/%E5%9D%9721-1.svg" alt="Dưới mắt, trái con trai phải con gái · P27 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-21.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-DeepSeek/%E5%9D%9721-1.svg" alt="Dưới mắt, trái con trai phải con gái · P27 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-23.html"><b>Vân thiên la ở góc trán</b></a>　<sub>P27 · 28:03–29:40</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Astra/%E5%9D%9723-1.svg" alt="Vân thiên la ở góc trán · P27 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Kimi/%E5%9D%9723-1.svg" alt="Vân thiên la ở góc trán · P27 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-DeepSeek/%E5%9D%9723-1.svg" alt="Vân thiên la ở góc trán · P27 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-25.html"><b>Cô Loan ở tây bắc thì thêm hung</b></a>　<sub>P27 · 31:12–32:27</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Astra/%E5%9D%9725-1.svg" alt="Cô Loan ở tây bắc thì thêm hung · P27 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-Kimi/%E5%9D%9725-1.svg" alt="Cô Loan ở tây bắc thì thêm hung · P27 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P27-25.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P27-DeepSeek/%E5%9D%9725-1.svg" alt="Cô Loan ở tây bắc thì thêm hung · P27 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-05.html"><b>Loan Hỷ gặp Thái Dương lạc hãm</b></a>　<sub>P29 · 05:34–06:55</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Astra/%E5%9D%9705-2.svg" alt="Loan Hỷ gặp Thái Dương lạc hãm · P29 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Kimi/%E5%9D%9705-1.svg" alt="Loan Hỷ gặp Thái Dương lạc hãm · P29 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-DeepSeek/%E5%9D%9705-1.svg" alt="Loan Hỷ gặp Thái Dương lạc hãm · P29 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-07.html"><b>35 tuổi là nhân, 36 tuổi là quả</b></a>　<sub>P29 · 08:19–09:45</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Astra/%E5%9D%9707-1.svg" alt="35 tuổi là nhân, 36 tuổi là quả · P29 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Kimi/%E5%9D%9707-1.svg" alt="35 tuổi là nhân, 36 tuổi là quả · P29 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-07.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-DeepSeek/%E5%9D%9707-1.svg" alt="35 tuổi là nhân, 36 tuổi là quả · P29 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-15.html"><b>Tướng mày đậm nhạt</b></a>　<sub>P29 · 20:39–22:12</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Astra/%E5%9D%9715-1.svg" alt="Tướng mày đậm nhạt · P29 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-Kimi/%E5%9D%9715-1.svg" alt="Tướng mày đậm nhạt · P29 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P29-15.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P29-DeepSeek/%E5%9D%9715-1.svg" alt="Tướng mày đậm nhạt · P29 · DeepSeek" width="100%"></a></td>
</tr>
</table>

</details>

<details>
<summary>P37 / P48　Thế đất, quẻ và lá ví dụ · 8 nhóm</summary>

<table>
<tr><th align="center" width="33%">Astra</th><th align="center" width="34%">Kimi</th><th align="center" width="33%">DeepSeek</th></tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-01.html"><b>Sáu thần trên mặt và phương vị</b></a>　<sub>P37 · 00:00–02:06</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-01.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Astra/%E5%9D%9701-1.svg" alt="Sáu thần trên mặt và phương vị · P37 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-01.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Kimi/%E5%9D%9701-1.svg" alt="Sáu thần trên mặt và phương vị · P37 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-01.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-DeepSeek/%E5%9D%9701-1.svg" alt="Sáu thần trên mặt và phương vị · P37 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-03.html"><b>Thanh Long Chu Tước phân hình</b></a>　<sub>P37 · 04:09–05:53</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Astra/%E5%9D%9703-1.svg" alt="Thanh Long Chu Tước phân hình · P37 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Kimi/%E5%9D%9703-1.svg" alt="Thanh Long Chu Tước phân hình · P37 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-03.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-DeepSeek/%E5%9D%9703-1.svg" alt="Thanh Long Chu Tước phân hình · P37 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-09.html"><b>Câu Trần, tượng đứt đoạn</b></a>　<sub>P37 · 15:06–16:34</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Astra/%E5%9D%9709-1.svg" alt="Câu Trần, tượng đứt đoạn · P37 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Kimi/%E5%9D%9709-1.svg" alt="Câu Trần, tượng đứt đoạn · P37 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-09.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-DeepSeek/%E5%9D%9709-1.svg" alt="Câu Trần, tượng đứt đoạn · P37 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-19.html"><b>Sơn long kết huyệt và hướng</b></a>　<sub>P37 · 32:07–33:58</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Astra/%E5%9D%9719-2.svg" alt="Sơn long kết huyệt và hướng · P37 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-Kimi/%E5%9D%9719-2.svg" alt="Sơn long kết huyệt và hướng · P37 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P37-19.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P37-DeepSeek/%E5%9D%9719-2.svg" alt="Sơn long kết huyệt và hướng · P37 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-05.html"><b>Quẻ Hoán, hôn nhân tiên thiên và hậu thiên</b></a>　<sub>P48 · 07:32–09:56</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Astra/%E5%9D%9705-1.svg" alt="Quẻ Hoán, hôn nhân tiên thiên và hậu thiên · P48 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Kimi/%E5%9D%9705-1.svg" alt="Quẻ Hoán, hôn nhân tiên thiên và hậu thiên · P48 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-05.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-DeepSeek/%E5%9D%9705-1.svg" alt="Quẻ Hoán, hôn nhân tiên thiên và hậu thiên · P48 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-16.html"><b>Tham Lang tại Tý Hóa Lộc, bàn việc đánh bạc</b></a>　<sub>P48 · 37:23–39:29</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-16.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Astra/%E5%9D%9716-1.svg" alt="Tham Lang tại Tý Hóa Lộc, bàn việc đánh bạc · P48 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-16.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Kimi/%E5%9D%9716-1.svg" alt="Tham Lang tại Tý Hóa Lộc, bàn việc đánh bạc · P48 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-16.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-DeepSeek/%E5%9D%9716-1.svg" alt="Tham Lang tại Tý Hóa Lộc, bàn việc đánh bạc · P48 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-17.html"><b>Mặt chữ Phong và tướng đồ tể</b></a>　<sub>P48 · 39:29–41:29</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Astra/%E5%9D%9717-1.svg" alt="Mặt chữ Phong và tướng đồ tể · P48 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Kimi/%E5%9D%9717-1.svg" alt="Mặt chữ Phong và tướng đồ tể · P48 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-17.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-DeepSeek/%E5%9D%9717-1.svg" alt="Mặt chữ Phong và tướng đồ tể · P48 · DeepSeek" width="100%"></a></td>
</tr>
<tr><td colspan="3"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-23.html"><b>Khoa gặp Kỵ, khuyên bỏ Khoa</b></a>　<sub>P48 · 48:55–50:24</sub></td></tr>
<tr>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Astra/%E5%9D%9723-1.svg" alt="Khoa gặp Kỵ, khuyên bỏ Khoa · P48 · Astra" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-Kimi/%E5%9D%9723-1.svg" alt="Khoa gặp Kỵ, khuyên bỏ Khoa · P48 · Kimi" width="100%"></a></td>
<td align="center"><a href="https://renhuai123.github.io/nishi-ziwei-biji/duizhao/P48-23.html"><img src="./research/nishi-video-reading-sanjia/%E5%BA%B7%E5%A5%88%E5%B0%94%E7%AC%94%E8%AE%B0/%E5%9B%BE/P48-DeepSeek/%E5%9D%9723-1.svg" alt="Khoa gặp Kỵ, khuyên bỏ Khoa · P48 · DeepSeek" width="100%"></a></td>
</tr>
</table>

</details>

<a name="sketches"></a>

### Tuyển ghi chú có hình đời đầu

Bản ghi thứ nhất vẽ lại chữ trên bảng và lá số ngay cạnh phần hỏi đáp. Đây chọn 16 hình; bấm hình để đọc toàn bộ hỏi đáp của tập đó. Muốn xem tiếp, mở [mục lục ghi chú từng khung](./research/nishi-video-reading/README.md#四16-个图文案例).

<table>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P03/P03-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P03/图/图01.svg" alt="P03 · Ví dụ qua sông" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P03/P03-康奈尔笔记.md"><b>P03</b> · Ví dụ qua sông</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P05/P05-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P05/图/图02.svg" alt="P05 · Gò má" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P05/P05-康奈尔笔记.md"><b>P05</b> · Gò má</a></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P07/P07-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P07/图/图03.svg" alt="P07 · Giờ Tý muộn và giờ Tý sớm" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P07/P07-康奈尔笔记.md"><b>P07</b> · Giờ Tý muộn và giờ Tý sớm</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P09/P09-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P09/图/图02.svg" alt="P09 · Cách Hỏa Tham và cách Hỏa Quý" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P09/P09-康奈尔笔记.md"><b>P09</b> · Cách Hỏa Tham và cách Hỏa Quý</a></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P11/P11-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P11/图/图13.svg" alt="P11 · Vũ Tham nhập miếu" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P11/P11-康奈尔笔记.md"><b>P11</b> · Vũ Tham nhập miếu</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P13/P13-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P13/图/图13.svg" alt="P13 · Cách minh châu xuất hải" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P13/P13-康奈尔笔记.md"><b>P13</b> · Cách minh châu xuất hải</a></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P15/P15-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P15/图/图01.svg" alt="P15 · Nhật lệ trung thiên và Cự Nhật hội Mệnh" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P15/P15-康奈尔笔记.md"><b>P15</b> · Nhật lệ trung thiên và Cự Nhật hội Mệnh</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P17/P17-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P17/图/图15.svg" alt="P17 · Hóa Quyền tại cung Tài Bạch" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P17/P17-康奈尔笔记.md"><b>P17</b> · Hóa Quyền tại cung Tài Bạch</a></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P19/P19-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P19/图/图01.svg" alt="P19 · Anh tinh nhập miếu và Thái Âm Hóa Lộc" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P19/P19-康奈尔笔记.md"><b>P19</b> · Anh tinh nhập miếu và Thái Âm Hóa Lộc</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P21/P21-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P21/图/图04.svg" alt="P21 · Cự Môn Thái Dương hội Mệnh" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P21/P21-康奈尔笔记.md"><b>P21</b> · Cự Môn Thái Dương hội Mệnh</a></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P23/P23-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P23/图/图05.svg" alt="P23 · Khoa Quyền Lộc Kỵ" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P23/P23-康奈尔笔记.md"><b>P23</b> · Khoa Quyền Lộc Kỵ</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P25/P25-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P25/图/图04.svg" alt="P25 · Khoa Quyền Lộc tam hội" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P25/P25-康奈尔笔记.md"><b>P25</b> · Khoa Quyền Lộc tam hội</a></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P27/P27-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P27/图/图06.svg" alt="P27 · Thiên văn và địa lý xem cùng nhau" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P27/P27-康奈尔笔记.md"><b>P27</b> · Thiên văn và địa lý xem cùng nhau</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P29/P29-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P29/图/图10.svg" alt="P29 · Chỉ tay đưa vào hậu thiên bát quái" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P29/P29-康奈尔笔记.md"><b>P29</b> · Chỉ tay đưa vào hậu thiên bát quái</a></td>
</tr>
<tr>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P37/P37-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P37/图/图05.svg" alt="P37 · Đẩu Quân xem nguyệt lệnh" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P37/P37-康奈尔笔记.md"><b>P37</b> · Đẩu Quân xem nguyệt lệnh</a></td>
<td align="center" valign="top" width="50%"><a href="./research/nishi-video-reading/康奈尔笔记/P48/P48-康奈尔笔记.md"><img src="./research/nishi-video-reading/康奈尔笔记/P48/图/图01.svg" alt="P48 · Tham Lang Hóa Lộc và mặt chữ Phong" width="100%"></a><br><a href="./research/nishi-video-reading/康奈尔笔记/P48/P48-康奈尔笔记.md"><b>P48</b> · Tham Lang Hóa Lộc và mặt chữ Phong</a></td>
</tr>
</table>

[Về bộ hình](#gallery) · [Tra một lá](#datasets) · [Chạy tại máy](#start)

<a name="history"></a>

## Các lần cập nhật

<details>
<summary>Tháng 12 năm 2026 · Ghi chú trên lớp và bộ dữ liệu</summary>

<a name="上一轮更新2026-12-13"></a>
<a name="上一轮更新2026-12-12"></a>
<a name="上一轮更新2026-12-01-三家-ai-独立学习笔记"></a>

- **14 tháng 12.** Kiểm lại 196 câu hỏi lúc đó, xác nhận 122 câu. Việc chỉnh 74 câu còn lại xem [cập nhật lần này](#latest).
- **13 tháng 12.** Phát hành [v6.0](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v6.0-all-humanity), gồm 516.984 lá các năm 1900–2099.
- **12 tháng 12.** Phát hành [v5.0](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v5.0-1950-2050), tải dữ liệu bản mệnh theo năm.
- **6 tháng 12.** Gộp [ghi chú 17 tập](./research/nishi-video-reading-final/), xếp ba cách viết cạnh nhau theo thời gian.
- **1 tháng 12.** Công bố [51 bản ghi độc lập](./research/nishi-video-reading-sanjia/), gồm 3.121 sơ đồ.

[Xem 80 ca có hình trước khi gộp](./research/nishi-video-reading-sanjia/README.md#三80-个案例三家画同一处)

</details>

<details>
<summary>Tháng 9 đến tháng 11 năm 2026 · Ghi chú có hình, đọc từng khung và cập nhật bộ máy</summary>

<a name="更早的更新2026-11-21"></a>
<a name="更早一轮2026-11-13"></a>
<a name="再上一轮更新2026-10-15"></a>
<a name="更早的更新2026-09-21"></a>

- **21 tháng 11.** [Ghi chú có hình](./research/nishi-video-reading/README.md#四16-个图文案例) thêm sơ đồ chữ trên bảng và lá số vẽ lại.
- **13 tháng 11.** Phát hành [bản đọc từng khung](./research/nishi-video-reading/) và tóm tắt bài giảng.
- **15 tháng 10.** Phát hành [luận giải bản mệnh v4.0](https://github.com/Renhuai123/ziwei-doushu/releases/tag/v4.0-13d).
- **21 tháng 9.** Cập nhật bộ máy lập lá số và giao diện ví dụ. Xem [ghi chép lúc đó](https://github.com/Renhuai123/ziwei-doushu/blob/220fc4dc57aa91bc37e9b7cb3e12a8f7bd051740/README.md#更早的更新2026-09-21).

[Xem nhật ký cập nhật và tập hình trước khi đổi bố cục](https://github.com/Renhuai123/ziwei-doushu/blob/220fc4dc57aa91bc37e9b7cb3e12a8f7bd051740/README.md#上一轮更新2026-12-13)

#### Hình cập nhật lúc đó

Số trên hình thuộc bản phát hành của ngày đó. Thống kê mới nhất xem [cập nhật lần này](#latest).

<p align="center"><a href="./docs/update-20261113.png"><img src="./docs/update-20261113.png" alt="2026-11-13 · Đọc từng khung" width="635"></a><br><sub>2026-11-13 · Đọc từng khung</sub></p>

<p align="center"><a href="./docs/update-20261015.png"><img src="./docs/update-20261015.png" alt="2026-10-15 · Dữ liệu bản mệnh" width="635"></a><br><sub>2026-10-15 · Dữ liệu bản mệnh</sub></p>

<p align="center"><a href="./docs/update-20260921.png"><img src="./docs/update-20260921.png" alt="2026-09-21 · Bộ máy lập lá số và giao diện" width="635"></a><br><sub>2026-09-21 · Bộ máy lập lá số và giao diện</sub></p>

</details>

[Về đầu trang](#tử-vi-đẩu-số--bộ-máy-lập-lá-số-mã-nguồn-mở)
