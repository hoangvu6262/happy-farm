# Happy Farm — Game Design Document

- **Phiên bản:** 1.0
- **Ngày:** 03/12/2026
- **Trạng thái:** Bản thiết kế chi tiết để rà soát
- **Thể loại:** Cozy Pig Farming & Farm Business Simulation
- **Nền tảng:** Desktop (macOS, Windows)
- **Engine:** Godot 4.x, Forward+
- **Chế độ:** Chơi đơn, lưu cục bộ
- **Ngôn ngữ tài liệu:** Tiếng Việt

## 1. Mục đích và phạm vi tài liệu

Tài liệu này mô tả trải nghiệm đích, luật chơi, mối quan hệ giữa các hệ thống và các giá trị cân bằng khởi điểm cho Happy Farm. Trọng tâm là một trang trại nuôi heo có vòng đời, chăm sóc, sinh sản, trồng nguyên liệu, chế biến thức ăn, nhân công và kinh tế mua bán theo khối lượng.

Tài liệu không phải hướng dẫn chăn nuôi, thú y hoặc tư vấn kinh doanh ngoài đời. Những dữ liệu thực tế chỉ là mốc tham chiếu để tạo cảm giác hợp lý; gameplay được nén thời gian và đơn giản hóa có chủ đích.

### 1.1 Quan hệ với tài liệu hiện có

- `docs/GAME_DESIGN.md` mô tả tầm nhìn cozy, prototype và MVP hiện tại.
- Tài liệu này mở rộng thiết kế thành đặc tả chi tiết, không tự động thay đổi ticket hoặc code đã có.
- `docs/SPRINTS.md` tiếp tục là nguồn sự thật về trạng thái triển khai và tiêu chí của từng ticket.
- Khi có xung đột, giữ nguyên hành vi hiện có cho đến khi quyết định trong mục 32 được xác nhận và sprint liên quan được cập nhật.

### 1.2 Nhãn độ tin cậy của thông số

| Nhãn | Ý nghĩa |
|---|---|
| **[TT] Thực tế tham chiếu** | Khoảng hoặc quy luật ngoài đời dùng để định hướng, không phải cam kết gameplay |
| **[GL] Giả lập gameplay** | Giá trị được nén hoặc đơn giản hóa để trò chơi dễ hiểu và dễ cân bằng |
| **[GXN] Giả định chưa xác nhận** | Đề xuất cần chủ dự án duyệt trước khi trở thành luật cuối cùng |

Mọi giá trị không có nguồn thực tế đi kèm mặc định là **[GL]**. Mọi mục trong “Quyết định chưa xác nhận” mặc định là **[GXN]**.

## 2. Tầm nhìn sản phẩm

Happy Farm là game mô phỏng 3D góc nhìn isometric, nơi người chơi xây dựng một trang trại heo dễ thương nhưng vận hành theo logic kinh tế có chiều sâu. Người chơi được quan sát heo sống như những cá thể, trực tiếp chăm sóc ở quy mô nhỏ, rồi chuyển dần sang phân công nhân công và tự động hóa khi trang trại phát triển.

Trải nghiệm phải tạo được hai niềm vui song song:

1. **Niềm vui chăm sóc:** heo phản ứng rõ ràng với thức ăn, nước, vệ sinh, môi trường và sự quan tâm.
2. **Niềm vui quản lý:** mỗi quyết định mua, nuôi, trồng, chế biến, thuê người hoặc bán heo đều có chi phí cơ hội dễ hiểu.

## 3. Trụ cột thiết kế

### 3.1 Cozy, không trừng phạt quá mức

- Không có nhiệm vụ hằng ngày bắt buộc hoặc yêu cầu đăng nhập theo giờ thật.
- Heo không chết chỉ vì người chơi nghỉ game hoặc quên chăm sóc.
- Bỏ bê làm giảm tăng trưởng, sức khỏe, giá bán và hiệu suất sinh sản; hệ quả có thể phục hồi.
- Phá sản cứng không thuộc MVP. Khi thiếu tiền, người chơi vẫn có đường phục hồi cơ bản.

### 3.2 Heo là cá thể sống

- Mỗi con có ID, tên, giới tính, tuổi, cân nặng, nhu cầu, sức khỏe, tính khí và lịch sử sinh sản riêng.
- Hoạt ảnh, kích thước, hành vi và bảng trạng thái phản ánh tình trạng của heo.
- Các nhu cầu dẫn đến hành vi có thể quan sát, không chỉ là thanh số giảm dần.

### 3.3 Chân thực có chọn lọc

- Giữ logic nhân quả thật: ăn uống và môi trường ảnh hưởng tăng trưởng; vệ sinh ảnh hưởng nguy cơ bệnh; chất lượng giống ảnh hưởng con non.
- Nén thời gian, giảm số vi chất và gộp thao tác lặp lại để giữ nhịp chơi 10–30 phút mỗi phiên.
- Không mô phỏng chi tiết gây khó chịu hoặc không phục vụ quyết định gameplay.

### 3.4 Kinh tế minh bạch

- Mua bán heo theo kg; mọi giao dịch hiển thị khối lượng, đơn giá, phí và tổng tiền trước xác nhận.
- Người chơi hiểu vì sao lời hoặc lỗ qua báo cáo chi phí thức ăn, lao động, vận hành và doanh thu.
- Giá biến động trong biên độ có thể dự đoán, không ngẫu nhiên cực đoan.

### 3.5 Tiến triển từ thủ công đến quản lý

- Quy mô nhỏ khuyến khích người chơi tự cho ăn, tắm, dọn chuồng và gieo trồng.
- Quy mô vừa mở khóa nhân công, lịch công việc và thiết bị.
- Tự động hóa giảm thao tác lặp lại nhưng vẫn tiêu tốn chi phí và cần giám sát.

### 3.6 Dữ liệu cấu hình được

Các con số về tốc độ thời gian, nhu cầu, tăng trưởng, giá, năng suất, công thức thức ăn và công suất công trình phải có thể cân bằng bằng dữ liệu, không gắn cứng vào logic gameplay.

## 4. Đối tượng và nhịp chơi

- Người chơi thích game cozy, động vật, trang trí và quản lý nhẹ đến trung bình.
- Phiên chơi chuẩn: 10–30 phút.
- Một phiên nên có ít nhất một quyết định ngắn hạn và một tiến triển nhìn thấy được.
- Người chơi có thể tạm dừng bất kỳ lúc nào; đóng game dừng mô phỏng trong MVP.
- Độ phức tạp được mở khóa dần; người chơi mới không phải hiểu sinh sản, phối trộn và dòng tiền ngay ngày đầu.

## 5. Vòng lặp gameplay

### 5.1 Vòng lặp phút–ngày

1. Kiểm tra cảnh báo và tình trạng đàn.
2. Bổ sung thức ăn, nước hoặc giao việc cho nhân công.
3. Tắm heo, dọn chuồng, xử lý nhu cầu cấp thiết.
4. Trồng, chăm hoặc thu hoạch cây đang đến kỳ.
5. Quan sát heo ăn, nghỉ, đi lại và tăng trưởng.
6. Bán sản phẩm hoặc mua vật tư khi cần.
7. Sắp xếp công việc cho ngày tiếp theo.

### 5.2 Vòng lặp chu kỳ nuôi

1. Mua heo con hoặc tạo đàn con bằng sinh sản.
2. Nuôi qua các giai đoạn với khẩu phần và điều kiện phù hợp.
3. Theo dõi cân nặng, chi phí tích lũy và giá thị trường.
4. Chọn bán theo kg hoặc giữ lại làm giống.
5. Tái đầu tư vào chuồng, đất, cây trồng, thức ăn, nhân công hoặc tự động hóa.

### 5.3 Vòng lặp dài hạn

Mở rộng đất → tăng công suất chuồng → tự chủ nguyên liệu → chế biến cám → cải thiện giống → thuê chuyên môn → tối ưu lợi nhuận và thẩm mỹ trang trại.

## 6. Điều kiện bắt đầu và mục tiêu

### 6.1 Gói khởi đầu đề xuất **[GL][GXN]**

- 1 khu đất khoảng 50 × 50 m.
- 1 chuồng nhỏ và 1 ô quây.
- 2 heo con khác giới, chưa đủ tuổi sinh sản.
- 1 máng ăn, 1 máng nước.
- 200 kg cám tiêu chuẩn.
- 50.000 Farm Coins.
- Không có nhân công; người chơi thực hiện công việc trực tiếp.

### 6.2 Mục tiêu mềm

- Nuôi heo đầu tiên đạt trọng lượng bán.
- Duy trì đàn khỏe và chuồng sạch.
- Bán lứa đầu có lợi nhuận.
- Tự sản xuất một phần nguyên liệu thức ăn.
- Tạo lứa heo con đầu tiên.
- Mở rộng thành trang trại vận hành ổn định.

Không có điều kiện “thắng” bắt buộc. Thành tựu và cột mốc chỉ gợi ý hướng chơi.

## 7. Hệ thống thời gian

### 7.1 Đồng hồ mô phỏng

- **[GL][GXN]** 1 ngày game = 8 phút ở tốc độ 1×.
- Tốc độ: tạm dừng, 1×, 2× và 4×.
- 4× tự hạ về 1× khi xuất hiện cảnh báo nghiêm trọng hoặc hộp thoại quyết định.
- Nhu cầu, tăng trưởng, cây trồng, lịch nhân công và thị trường đều dùng cùng một thời gian mô phỏng.
- UI hiển thị ngày, giờ, tốc độ và trạng thái tạm dừng.

### 7.2 Quy đổi thời gian thiết kế **[GL]**

Không mô phỏng từng ngày đời thật theo tỷ lệ trực tiếp. “Ngày tuổi sinh học” là đơn vị dữ liệu; game có thể cộng nhiều ngày tuổi sau một ngày game để chu kỳ nuôi hoàn thành trong số phiên chơi hợp lý.

Thiết lập khởi điểm đề xuất:

| Chế độ | Quy đổi | Mục đích |
|---|---:|---|
| Prototype/kiểm thử | 1 ngày game = 7 ngày sinh học | Kiểm tra nhanh vòng đời |
| Normal | 1 ngày game = 3 ngày sinh học | Một chu kỳ nuôi khoảng 20–35 ngày game |
| Relaxed **[GXN]** | 1 ngày game = 2 ngày sinh học | Nhịp chậm, nhiều thời gian trang trí |

### 7.3 Ngày đêm và mùa vụ

- MVP chỉ cần đồng hồ ngày, chưa bắt buộc chu kỳ ánh sáng đầy đủ.
- Sau MVP có sáng, trưa, chiều, tối; ban đêm vẫn đủ sáng để thao tác.
- **[GXN]** Một mùa dài 28 ngày game; mùa tác động nhẹ đến cây và giá, không phá hủy mùa vụ.

## 8. Mô hình dữ liệu cá thể heo

Mỗi heo cần tối thiểu:

| Nhóm | Thuộc tính |
|---|---|
| Nhận dạng | stable_id, tên, giống, giới tính, ngày sinh |
| Hình thể | cân nặng kg, giai đoạn, tỷ lệ hiển thị, biến thể ngoại hình |
| Nhu cầu | đói, khát, năng lượng, sạch sẽ, thoải mái xã hội |
| Tình trạng | sức khỏe, stress, tăng trưởng trung bình, giá trị ước tính |
| Hành vi | trạng thái AI, mục tiêu, vị trí chuồng, điểm tương tác |
| Sinh sản | trưởng thành, khả năng sinh sản, thai kỳ, cooldown, cha/mẹ |
| Kinh tế | giá mua, chi phí nuôi tích lũy, trọng lượng lúc mua |

Các thang nhu cầu dùng 0–100. Quy ước phải nhất quán:

- Đói/khát/stress: 0 tốt, 100 xấu.
- Sức khỏe/sạch sẽ/năng lượng/hạnh phúc: 0 xấu, 100 tốt.

## 9. Vòng đời và tăng trưởng

### 9.1 Giai đoạn đời

| Giai đoạn | Thực tế tham chiếu | Gameplay Normal đề xuất | Đặc điểm |
|---|---|---|---|
| Sơ sinh | **[TT]** 0–khoảng 28 ngày trước cai sữa theo hệ thống phúc lợi tham chiếu | **[GL]** 0–3 ngày game | Phụ thuộc heo mẹ, cần ấm và sạch |
| Cai sữa | **[TT]** Khoảng 3–10 tuần tùy mô hình | **[GL]** 4–8 ngày game | Chuyển sang cám starter, stress cao hơn |
| Tăng trưởng | **[TT]** Khoảng 10–17 tuần | **[GL]** 9–16 ngày game | Tăng cân nhanh, tiêu thụ nhiều |
| Vỗ béo | **[TT]** Khoảng 17–26 tuần | **[GL]** 17–28 ngày game | Tối ưu trọng lượng và chi phí thức ăn |
| Trưởng thành | **[TT]** Thời điểm sinh dục và phối giống phụ thuộc giống, thể trạng | **[GL]** Từ ngày game 29 và đủ điều kiện | Có thể bán hoặc giữ làm giống |
| Già **[GXN]** | Không cần mô phỏng chi tiết trong MVP | **[GL]** Sau nhiều chu kỳ sinh sản | Hiệu suất sinh sản giảm nhẹ |

### 9.2 Công thức tăng cân **[GL]**

```text
tăng_cân_ngày = tăng_cân_cơ_sở
               × hệ_số_giai_đoạn
               × hệ_số_dinh_dưỡng
               × hệ_số_nước
               × hệ_số_sức_khỏe
               × hệ_số_stress
               × biến_thiên_cá_thể
```

Giới hạn khởi điểm:

- Hệ số dinh dưỡng: 0,35–1,10.
- Hệ số nước: 0,50–1,00.
- Hệ số sức khỏe: 0,50–1,00.
- Hệ số stress: 0,70–1,00.
- Biến thiên cá thể: 0,90–1,10, xác định từ giống/gen khi sinh.
- Không tăng cân âm trong MVP; chăm sóc kém làm chậm hoặc dừng tăng trưởng.

### 9.3 Hiển thị tăng trưởng

- Tuổi cho biết giai đoạn sống. Cân nặng thể hiện mức phát triển của từng con, quyết định kích thước hiển thị và là cơ sở tính giá bán theo kg. Hai con cùng tuổi có thể khác cân nặng do điều kiện chăm sóc.
- Heo không khỏe có thể ăn ít và chậm hoặc ngừng tăng cân. Trong MVP, heo giữ cân nặng và kích thước đã đạt khi ốm, rồi tiếp tục tăng trưởng khi hồi phục nếu vẫn còn trong giai đoạn tăng cân.
- **[GL]** Ví dụ ở cùng ngày tuổi thứ 12 trong game, Bông nặng 31 kg nhờ được chăm đều, còn Mít nặng 26 kg sau một đợt ốm. Bảng của Mít hiển thị “Tăng cân chậm vì sức khỏe thấp” khi sức khỏe đang hạn chế tăng trưởng. Số cân trong ví dụ dùng để minh họa, chưa phải mốc cân bằng.
- Scale hình ảnh nội suy theo căn bậc ba của tỷ lệ cân nặng để tránh heo phình quá mức.
- Collision và điểm tương tác cập nhật theo mốc giai đoạn, không thay đổi mỗi frame.
- Nếu có model riêng, chuyển model tại mốc sơ sinh/cai sữa/trưởng thành; nếu không, dùng scale và vật liệu biến thể.
- Không được làm heo kẹt navigation khi đổi kích thước.

### 9.4 Trọng lượng mục tiêu **[GL][GXN]**

- Sơ sinh: 1,2–1,8 kg.
- Cai sữa: 6–10 kg.
- Bắt đầu tăng trưởng: 20–30 kg.
- Trọng lượng bán tối ưu: 95–120 kg.
- Trên 130 kg: tăng chi phí thức ăn nhanh hơn giá trị tăng thêm.

Đây là dải cân bằng gameplay, không phải tiêu chuẩn áp dụng cho mọi giống ngoài đời.

## 10. Nhu cầu, sức khỏe và phúc lợi

### 10.1 Nhu cầu cốt lõi

- Đói tăng theo thời gian, giai đoạn và hoạt động.
- Khát tăng nhanh hơn đói và tăng thêm khi nóng.
- Năng lượng giảm khi di chuyển, ăn, chơi; phục hồi khi nghỉ.
- Sạch sẽ giảm từ thời gian trong chuồng, mật độ và lượng chất thải.
- Stress tăng do đói/khát cao, chuồng bẩn, quá đông, bệnh hoặc bị di chuyển nhiều.
- Hạnh phúc là chỉ số 0–100 của từng con, dựa vào mức no, đủ nước, độ sạch, chỗ nghỉ và mật độ chuồng. Chỉ số thay đổi dần và bảng heo hiển thị nguyên nhân chính khi hạnh phúc thấp.
- Heo vui có thể chơi và khám phá thường xuyên hơn. Hạnh phúc cao kéo dài có thể trở thành điều kiện sinh sản sau MVP **[GXN]**.

### 10.2 Ngưỡng phản hồi **[GL]**

| Mức | Giá trị | Hành vi |
|---|---:|---|
| Bình thường | 0–49 xấu / 51–100 tốt | Không cảnh báo |
| Cần chú ý | 50–74 xấu / 26–50 tốt | Biểu tượng vàng, AI ưu tiên xử lý |
| Nghiêm trọng | 75–89 xấu / 11–25 tốt | Biểu tượng cam, giảm tăng trưởng rõ |
| Khẩn cấp | 90–100 xấu / 0–10 tốt | Biểu tượng đỏ, sức khỏe giảm nhưng không chết |

### 10.3 Bệnh tật

MVP không cần danh mục bệnh chi tiết. Hệ thống ban đầu dùng trạng thái “không khỏe” với xác suất tăng khi:

- Chuồng bẩn kéo dài.
- Nước hoặc thức ăn không đạt chất lượng.
- Stress cao.
- Mật độ vượt công suất.
- Không cách ly heo mới mua.

Hậu quả: giảm ăn, giảm tăng trưởng, tăng chi phí điều trị và giảm giá bán. Điều trị hoàn tất theo thời gian; không có hình ảnh đau đớn hoặc chết chóc.

Sau MVP có thể thêm bệnh theo nhóm (tiêu hóa, hô hấp, da), tiêm phòng và cách ly. Không mô phỏng dịch bệnh thật theo cách có thể bị hiểu là hướng dẫn thú y.

## 11. Cho ăn và nước uống

### 11.1 Loại thức ăn

| Loại | Dùng cho | Giá trị gameplay |
|---|---|---|
| Cám starter | Heo cai sữa | Dễ tiêu, đắt, giảm stress cai sữa |
| Cám grower | Heo tăng trưởng | Cân bằng năng lượng và đạm |
| Cám finisher | Heo vỗ béo | Rẻ hơn, tối ưu chi phí/kg tăng trọng |
| Cám nái | Heo mang thai/nuôi con | Hỗ trợ thể trạng và sinh sản |
| Cám tiêu chuẩn | Mọi giai đoạn | Dùng đơn giản trong prototype, hiệu suất trung bình |

### 11.2 Máng ăn

- Có sức chứa kg, lượng hiện tại, loại cám, số điểm ăn đồng thời và mức sạch.
- Heo đói đặt yêu cầu đến máng phù hợp, giữ một điểm ăn, ăn và giải phóng điểm.
- Không cho lượng thức ăn âm hoặc vượt sức chứa.
- Quá ít điểm ăn gây chờ, stress và chênh lệch tăng trưởng trong đàn.
- Thức ăn lưu quá lâu **[GXN]** có thể giảm chất lượng sau MVP.

### 11.3 Nước uống

- Nước là nhu cầu bắt buộc và được ưu tiên hơn thức ăn.
- **[TT]** Nhu cầu nước ngoài đời thay đổi mạnh theo khối lượng, nhiệt độ và trạng thái sinh sản; tài liệu phúc lợi tham chiếu nêu khoảng từ 1–1,5 lít/ngày cho heo mới cai sữa đến 15–30 lít/ngày cho nái nuôi con.
- **[GL]** MVP có máng/núm uống với dung lượng, lưu lượng và trạng thái hoạt động; không mô phỏng chất lượng hóa học.
- Thiếu nước làm giảm tăng trưởng nhanh và tạo cảnh báo ưu tiên cao.

### 11.4 Tiêu thụ thức ăn **[GL]**

```text
thức_ăn_tiêu_thụ = nhu_cầu_cơ_sở_theo_giai_đoạn
                    × hệ_số_khối_lượng
                    × hệ_số_sinh_sản
                    × hệ_số_nhiệt_độ
```

Chỉ số FCR hiển thị ở báo cáo đàn:

```text
FCR = kg thức ăn đã ăn / kg tăng trọng
```

FCR thấp hơn trong dải hợp lý là tốt hơn. Không dùng một FCR thật duy nhất cho mọi giống và khẩu phần.

## 12. Tắm heo, vệ sinh chuồng và chất thải

### 12.1 Tắm heo

- Đến lịch kiểm tra vệ sinh, heo đủ bẩn sẽ hiện lời nhắc nhẹ. Người chơi chọn **Tắm ngay**, **Để sau** hoặc **Giao nhân công** nếu đã thuê người. Hoãn một lần chỉ để độ sạch tiếp tục giảm theo sinh hoạt bình thường.
- Khi chọn tắm thủ công và heo đã sẵn sàng tại điểm tắm, camera chuyển từ góc nhìn trang trại sang góc cận chếch bên hông. Người chơi hướng vòi bằng chuột và giữ nút chuột để xịt sạch các vệt bùn nhìn thấy được. Mục tiêu thời lượng **[GL]** là 10–20 giây mỗi con.
- Nếu heo đang chơi, ăn hoặc ngủ, lệnh chờ đến khi hoạt động kết thúc. Trong lúc tắm, heo dành riêng cho thao tác này và quay về sinh hoạt bình thường sau đó.
- Hoàn tất giúp tăng độ sạch và có thể tăng nhẹ hạnh phúc. Hoàn tất hoặc hủy đều đưa camera và điều khiển về trạng thái quản lý trang trại, đồng thời giải phóng heo và điểm tắm. Hủy giữa chừng không cấp thưởng hoàn tất. Có thời gian chờ ngắn giữa hai lần tắm cho cùng một con.
- Nhân công dùng cùng quy tắc kiểm tra và giữ chỗ, không đổi camera người chơi. Bản thử đầu có một điểm tắm, một góc camera cận và vài vệt bùn. Tắm theo nhóm là mở rộng về sau.

### 12.2 Dọn chuồng

- Mỗi heo tạo “đơn vị chất thải” theo thời gian; hệ thống cộng dồn ở cấp ô chuồng thay vì spawn quá nhiều vật thể.
- Chất thải làm giảm điểm sạch chuồng và tăng nguy cơ không khỏe.
- Dọn chuồng tiêu tốn thời gian lao động và nước; nâng cấp thoát sàn giảm thời gian thực hiện.
- Hiệu ứng hình ảnh dùng decal/mesh gộp có giới hạn, không một node cho từng đơn vị chất thải.

### 12.3 Kinh tế tuần hoàn **[GXN, sau MVP]**

- Chất thải → khu ủ → phân hữu cơ.
- Phân hữu cơ dùng cho ruộng hoặc bán.
- Khu ủ có công suất, thời gian và yêu cầu khoảng cách; không mô phỏng khí sinh học trong MVP.

## 13. AI hành vi heo

### 13.1 Máy trạng thái

Trạng thái cốt lõi:

- `IDLE`
- `WANDER`
- `MOVE_TO_FOOD`
- `EAT`
- `MOVE_TO_WATER`
- `DRINK`
- `REST`
- `SEEK_CLEAN_AREA` **[sau MVP]**
- `SOCIALIZE` **[sau MVP]**

### 13.2 Chọn hành vi

1. Nhu cầu khẩn cấp có ưu tiên cao nhất.
2. Mục tiêu phải còn tồn tại, có tài nguyên, còn điểm sử dụng và có đường đi.
3. Heo giữ hành vi đủ lâu để tránh đổi trạng thái liên tục.
4. Khi navigation thất bại, heo hủy giữ chỗ, thử mục tiêu khác rồi trở về `IDLE`.
5. Quyết định AI cập nhật theo nhịp định kỳ và được rải thời điểm giữa các cá thể, không tính toàn đàn mỗi frame.

### 13.3 Tính cách **[GXN]**

Mỗi heo có 1–2 thiên hướng nhẹ: bình tĩnh, tò mò, ham ăn, thân thiện. Tính cách chỉ điều chỉnh xác suất hành vi và biểu cảm, không tạo lợi thế kinh tế lớn trong MVP.

## 14. Sinh sản và di truyền

### 14.1 Điều kiện phối giống **[GL]**

- Cùng loài, khác giới.
- Chỉ heo trưởng thành mới bật được quyền phối giống. Cả hai con trong cặp phải nặng trên 100 kg **[GL]**.
- Sức khỏe ≥ 70, stress ≤ 30, không đang điều trị.
- Heo nái không mang thai và hết cooldown sau lứa trước.
- Có chuồng đẻ còn chỗ trước ngày sinh dự kiến.
- Người chơi bật cho phép sinh sản và xác nhận cặp phối.

### 14.2 Chu kỳ sinh sản

- **[TT]** Chu kỳ động dục của heo thường khoảng 21 ngày; thai kỳ tham chiếu khoảng 114 ngày.
- **[GL]** Normal: phối giống → 12 ngày game mang thai → sinh con → 4 ngày game nuôi con → cai sữa → 6 ngày game hồi phục.
- UI hiển thị trạng thái, ngày dự sinh và điều kiện còn thiếu.
- Nếu chuồng đẻ chưa sẵn sàng, game cảnh báo sớm; không gây mất thai trong MVP.

### 14.3 Kích thước lứa **[GL][GXN]**

- 4–10 heo con mỗi lứa, trọng số tập trung ở 6–8 để giới hạn population.
- Số con bị giới hạn bởi chỗ trống toàn trang trại.
- Khi vượt công suất, người chơi phải mở rộng hoặc bán/chuyển heo; game không tự xóa cá thể.

### 14.4 Di truyền

MVP:

- Màu/hoa văn chọn từ cha, mẹ hoặc biến thể hiếm.
- Tăng trưởng, sức khỏe nền và hiệu quả thức ăn là giá trị trung bình của cha mẹ cộng biến thiên nhỏ.
- Không có gen lặn/phả hệ phức tạp hoặc bệnh di truyền.

Sau MVP có thể bổ sung phả hệ và hệ số cận huyết đơn giản, nhưng chỉ khi tạo ra quyết định gameplay rõ ràng.

## 15. Trồng trọt

### 15.1 Cây trồng cốt lõi

| Cây | Vai trò thức ăn | Chu kỳ **[GL]** | Độ khó |
|---|---|---:|---|
| Bắp | Năng lượng chính | 8 ngày game | Dễ |
| Lúa | Cám gạo/tấm sau xay | 10 ngày game | Trung bình |
| Đậu nành | Nguồn đạm sau chế biến | 12 ngày game | Trung bình |

Khoai mì, lúa mì và khoai lang là nội dung sau MVP.

### 15.2 Quy trình canh tác

1. Chuẩn bị ô ruộng.
2. Chọn giống và gieo hạt.
3. Tưới theo nhu cầu.
4. Bón phân tùy chọn.
5. Theo dõi tăng trưởng và cỏ dại đơn giản **[sau MVP]**.
6. Thu hoạch trong cửa sổ chín.
7. Chuyển sản phẩm vào kho.

### 15.3 Công thức năng suất **[GL]**

```text
năng_suất = năng_suất_cơ_sở
            × hệ_số_nước
            × hệ_số_phân_bón
            × hệ_số_thời_tiết
            × hệ_số_thu_hoạch_đúng_hạn
```

- Chăm tốt có thể đạt 100–115% năng suất cơ sở.
- Bỏ tưới kéo dài không xóa cây ngay; năng suất giảm đến tối thiểu 25%.
- Quên thu hoạch làm giảm dần chất lượng, không mất trắng đột ngột.

### 15.4 Cân bằng tự trồng và mua

- Mua nguyên liệu nhanh, ít vốn hạ tầng nhưng giá cao hơn.
- Tự trồng có biên lợi nhuận tốt hơn khi đất, lao động và kho được dùng hiệu quả.
- Tự trồng không luôn rẻ hơn; tính cả hạt giống, nước, nhân công, máy và chi phí cơ hội của đất.

## 16. Chế biến thức ăn

### 16.1 Chuỗi sản xuất

```text
Bắp ───────────────┐
Lúa → xay → cám gạo├→ nghiền/phối trộn → cám thành phẩm → silo/máng
Đậu nành → xử lý ──┘
```

Các công đoạn được đơn giản hóa thành công thức và thời gian máy; không mô phỏng quy trình công nghiệp nguy hiểm.

### 16.2 Công thức cám gameplay **[GL][GXN]**

| Công thức | Bắp | Cám gạo | Khô đậu | Premix mua | Hiệu suất |
|---|---:|---:|---:|---:|---|
| Tiêu chuẩn | 55% | 20% | 20% | 5% | Trung bình |
| Tăng trưởng | 50% | 15% | 30% | 5% | Tăng cân tốt, đắt hơn |
| Tiết kiệm | 45% | 35% | 15% | 5% | Rẻ, FCR kém hơn |
| Nái | 45% | 25% | 25% | 5% | Hỗ trợ sinh sản |

Các tỷ lệ trên là công thức game, không dùng làm khẩu phần chăn nuôi thật. Premix luôn được mua để tránh biến game thành mô phỏng vi chất.

### 16.3 Chất lượng cám

```text
chất_lượng = chất_lượng_nguyên_liệu
             × độ_phù_hợp_công_thức
             × hiệu_suất_máy
             × kỹ_năng_nhân_công
```

Chất lượng tác động nhẹ đến FCR, tăng trưởng và sức khỏe; không tạo thất bại khó hiểu.

## 17. Kho và logistics

- Kho quản lý theo loại tài nguyên và kg, không dùng inventory ô lưới.
- Mỗi kho có sức chứa; giao dịch hoặc thu hoạch không được vượt sức chứa nếu không có đích thay thế.
- Tài nguyên di chuyển bằng công việc vận chuyển. MVP có thể hoàn tất tức thời trong phạm vi trang trại nhỏ; sau MVP nhân công thực hiện vật lý.
- Giao dịch thêm/bớt tài nguyên phải nguyên tử: hoặc toàn bộ thành công, hoặc không thay đổi gì.
- Hư hỏng theo thời gian và lô hàng chi tiết được hoãn sau MVP.

## 18. AI nhân công

### 18.1 Vai trò

| Vai trò | Công việc chính |
|---|---|
| Nhân viên chăn nuôi | Cho ăn, bổ sung nước, tắm, dọn chuồng |
| Nhân viên trồng trọt | Gieo, tưới, bón, thu hoạch |
| Bác sĩ thú y | Kiểm tra và điều trị trạng thái không khỏe |
| Nhân viên kho | Vận chuyển nguyên liệu và thành phẩm |

MVP chỉ cần một vai trò “nhân viên nông trại” đa năng. Chuyên môn hóa là sau MVP.

### 18.2 Thuộc tính nhân công **[GL]**

- Lương/ngày game.
- Tốc độ di chuyển.
- Tốc độ thao tác.
- Kỹ năng theo nhóm việc.
- Năng lượng ca làm.
- Lịch làm việc và khu vực phụ trách.

### 18.3 Hàng đợi công việc

Mỗi công việc có loại, mục tiêu, mức ưu tiên, thời hạn, công cụ/tài nguyên cần thiết và trạng thái giữ chỗ.

Ưu tiên mặc định:

1. Nước uống khẩn cấp.
2. Sức khỏe/điều trị.
3. Thức ăn.
4. Chuồng bẩn nghiêm trọng.
5. Thu hoạch sắp quá hạn.
6. Tắm và vệ sinh thường.
7. Gieo trồng/vận chuyển.
8. Công việc trang trí.

Hai nhân công không được nhận cùng một điểm việc độc quyền. Khi công việc thất bại, giải phóng giữ chỗ và ghi lý do dễ đọc.

### 18.4 Giới hạn tự động hóa

- Nhân công không tự mua vật tư nếu chưa được người chơi bật ngân sách tự động.
- Không tự bán heo hoặc công trình.
- Thiếu tài nguyên phải báo, không lặp vô hạn.
- Người chơi có thể ưu tiên công việc và tạm dừng từng nhân công.

## 19. Hệ thống kinh tế

### 19.1 Tiền tệ

- Một tiền tệ: Farm Coins (FC).
- Giá trị FC là hư cấu; không cố định với VND hoặc tiền thật.
- Số dư không âm. Không có tiền thật, premium currency hoặc microtransaction.

### 19.2 Mua heo

```text
giá_mua = trọng_lượng_kg × đơn_giá_mua_theo_kg
          × hệ_số_giống × hệ_số_chất_lượng
          + phí_vận_chuyển
```

Màn hình mua hiển thị giống, giới tính, tuổi, cân nặng, sức khỏe, giá/kg, hệ số chất lượng, phí và tổng.

Heo mới mua cần chuồng còn chỗ. Sau MVP có thể yêu cầu cách ly; MVP chỉ cảnh báo và giảm nhẹ sức khỏe nếu nhập đàn ngay.

### 19.3 Bán heo theo kg

```text
doanh_thu_gộp = trọng_lượng_bán_kg × giá_thị_trường_kg
                × hệ_số_sức_khỏe × hệ_số_chất_lượng

tiền_nhận = doanh_thu_gộp - phí_giao_dịch - phí_vận_chuyển
```

Hệ số khởi điểm:

- Sức khỏe 90–100: 1,00.
- Sức khỏe 70–89: 0,95.
- Sức khỏe 50–69: 0,85.
- Dưới 50: không cho bán trong MVP; yêu cầu chăm sóc/điều trị.

Bán là tương tác thương mại phi đồ họa. Không mô tả giết mổ.

### 19.4 Giá thị trường **[GL][GXN]**

```text
giá_hôm_nay = giá_cơ_sở
              × xu_hướng_7_ngày
              × hệ_số_mùa
              × sự_kiện_nhẹ
```

- Biến động thông thường: ±2% mỗi ngày game.
- Biên độ so với giá cơ sở: 80–125%.
- UI hiển thị giá hiện tại, biểu đồ 7 ngày và xu hướng.
- Sự kiện có thông báo trước khi tác động lớn; không giảm/tăng đột ngột quá 10% trong một ngày.
- Giá mua cao hơn giá bán cùng loại để ngăn mua đi bán lại vô hạn.

### 19.5 Thu nhập và chi phí

Thu nhập:

- Bán heo theo kg.
- Bán heo giống theo chất lượng.
- Bán nông sản thừa.
- Bán cám hoặc phân hữu cơ sau MVP.

Chi phí:

- Heo giống.
- Thức ăn, hạt giống, premix, thuốc.
- Lương nhân công.
- Xây dựng, nâng cấp và bảo trì.
- Nước/điện gộp thành chi phí vận hành.
- Phí vận chuyển và giao dịch.

### 19.6 Lợi nhuận và báo cáo

```text
lợi_nhuận_lứa = doanh_thu_bán
                - giá_mua_đàn
                - thức_ăn
                - lao_động_phân_bổ
                - điều_trị
                - vận_hành_phân_bổ
                - phí
```

UI báo cáo phải tách ít nhất: doanh thu, thức ăn, con giống, lao động, xây dựng/vận hành và lợi nhuận. Người chơi không cần làm kế toán thủ công.

### 19.7 Chống bế tắc kinh tế

- Có gói cám cứu trợ giá cao, đủ cho một ngày đàn hiện tại **[GXN]**.
- Có thể bán nông sản hoặc đồ trang trí đã đặt với tỷ lệ hoàn lại rõ ràng.
- Không tự động thu hồi trang trại.
- Vay nợ, lãi suất và phá sản không thuộc MVP.

## 20. Xây dựng và mở rộng

### 20.1 Công trình

| Nhóm | Công trình |
|---|---|
| Chăn nuôi | Chuồng nhỏ, chuồng tăng trưởng, chuồng nái, chuồng đẻ |
| Tiện ích | Máng ăn, máng nước, kho, silo |
| Sản xuất | Máy xay, máy phối trộn, khu ủ phân |
| Trồng trọt | Ô ruộng, điểm tưới |
| Nhân công | Nhà nghỉ/khu làm việc **[sau MVP]** |
| Trang trí | Hàng rào, cổng, cây, hoa, ghế, đèn, đường đi |

### 20.2 Đặt công trình

- Preview trong suốt, xoay, snap tùy loại.
- Kiểm tra biên đất, va chạm, địa hình, lối vào và số dư.
- Vị trí không hợp lệ hiển thị đỏ và lý do.
- Tiền chỉ trừ sau khi đặt thành công.
- Hủy preview không thay đổi tài nguyên.

### 20.3 Công suất và mật độ

Mỗi chuồng có công suất heo, điểm ăn, điểm uống và mức thoải mái. Vượt công suất không bị cấm ngay nếu do sinh sản, nhưng tăng stress và tạo cảnh báo; mua thêm heo bị chặn khi không có chỗ.

### 20.4 Nâng cấp

Nâng cấp ưu tiên cải thiện một đặc tính rõ ràng: công suất, tốc độ vệ sinh, cách nhiệt, số điểm ăn/uống hoặc chi phí vận hành. Không dùng cây nâng cấp phức tạp trong MVP.

## 21. Tiến trình mở khóa

| Cấp trang trại | Quy mô định hướng | Mở khóa chính |
|---|---:|---|
| Hộ nhỏ | 2–20 heo | Chăm sóc trực tiếp, mua cám, bán theo kg |
| Gia đình | 20–60 heo | Nhân công đầu tiên, ruộng bắp/lúa/đậu |
| Thương mại | 60–150 heo | Phối trộn cám, chuồng chuyên dụng, báo cáo nâng cao |
| Công nghiệp **[sau MVP]** | 150+ heo | Tự động hóa, nhiều khu đất, logistics nâng cao |

Mở khóa dựa trên cột mốc kết hợp, không chỉ grind XP: số heo khỏe, lứa bán có lời, ngày vận hành, công trình và mục tiêu chăm sóc.

## 22. Camera, điều khiển và UI

### 22.1 Camera

- W/A/S/D hoặc phím mũi tên: di chuyển.
- Con lăn: zoom.
- Q/E: xoay.
- Kéo chuột giữa: pan.
- Click trái: chọn.
- Click phải/Escape: hủy hoặc bỏ chọn.

### 22.2 HUD chính

Hiển thị tối thiểu:

- Farm Coins.
- Ngày/giờ và tốc độ mô phỏng.
- Tổng số heo/sức chứa.
- Thức ăn chính trong kho.
- Cảnh báo ưu tiên.
- Lối vào Shop, Xây dựng, Nhân công và Báo cáo.

### 22.3 Bảng heo

- Tên, giới tính, tuổi, giai đoạn, cân nặng.
- Đói, khát, sức khỏe, sạch sẽ, stress.
- Hạnh phúc và nguyên nhân chính khi chỉ số thấp.
- Tốc độ tăng cân gần đây và giá bán ước tính.
- Lý do chậm lớn khi có, ví dụ thiếu nước, ăn ít hoặc sức khỏe thấp. Dùng cân nặng và xu hướng tăng cân để thể hiện mức phát triển của cá thể.
- Trạng thái sinh sản nếu có.
- Hành động: đổi tên, cho ăn, tắm, chuyển chuồng, phối giống, bán.

### 22.4 Nguyên tắc UI

- Màu dịu, panel bo tròn, icon nhất quán.
- Không dùng chỉ màu để truyền đạt cảnh báo; luôn có icon/text.
- Tooltip giải thích công thức đơn giản và lý do một nút bị khóa.
- Xác nhận cho bán heo, phá công trình và giao dịch lớn.
- Cảnh báo được gom nhóm, không spam từng cá thể nếu cùng nguyên nhân.

## 23. Âm thanh và phản hồi

- Âm thanh môi trường nông thôn, nhạc nhẹ tùy chọn.
- Heo có tiếng kêu khi đói, ăn, vui hoặc không khỏe nhưng không gây khó chịu liên tục.
- Hành động cho ăn, tắm, thu hoạch, mua bán có phản hồi âm thanh/hình ảnh ngắn.
- Tăng trưởng, sinh con và lứa bán đầu tiên có khoảnh khắc ăn mừng nhẹ.

## 24. Hệ thống lưu và tải

### 24.1 Dữ liệu phải lưu

- Phiên bản định dạng save.
- Tiền, ngày/giờ, tốc độ trước khi lưu.
- Inventory và sức chứa kho.
- Từng heo: ID ổn định, dữ liệu sinh học, nhu cầu, trạng thái, vị trí, quan hệ cha mẹ.
- Công trình: ID, loại, vị trí, xoay, cấp độ và tồn kho nội bộ.
- Ruộng và cây: loại, giai đoạn, tiến độ, nước/phân.
- Nhân công và hàng đợi việc cần thiết.
- Giá thị trường, lịch sử giá và seed ngẫu nhiên liên quan.
- Tiến trình mở khóa và cài đặt người chơi.

Không lưu node reference hoặc đường dẫn runtime không ổn định.

### 24.2 Quy tắc an toàn

- Lưu dưới `user://`.
- Ghi file tạm, xác minh rồi thay file chính.
- Giữ lại bản save hợp lệ trước đó.
- Validate kiểu, phạm vi và tham chiếu ID khi tải.
- Dữ liệu thiếu dùng giá trị mặc định an toàn; dữ liệu hỏng không làm crash.
- Migration theo `save_version`; không âm thầm bỏ cá thể hoặc tài nguyên.

### 24.3 Autosave và offline

- MVP: save thủ công và autosave mỗi đầu ngày game/10 phút thật **[GXN]**.
- Đóng game dừng thời gian; không có offline progression trong MVP.
- Khi save trong lúc nhân công đang làm, lưu trạng thái nghiệp vụ đủ để tải lại hoặc đưa công việc về hàng đợi an toàn.

## 25. Cân bằng game

### 25.1 Mục tiêu cân bằng MVP **[GL][GXN]**

- Người mới thấy phản hồi chăm sóc trong 1–2 phút.
- Heo đầu tiên đạt mốc bán trong 2–4 giờ chơi tích lũy.
- Lứa đầu có thể có lời 10–25% nếu chăm tốt và mua vật tư hợp lý.
- Chăm kém làm lợi nhuận thấp hoặc hòa vốn, không phá hủy save.
- Nhân công đầu tiên trở nên hữu ích khi có khoảng 12–20 heo hoặc ruộng hoạt động.
- Tự trồng + phối cám tốt giảm 10–20% chi phí thức ăn sau khi hoàn vốn hạ tầng.

### 25.2 Vòi và bồn kinh tế

Nguồn tiền vào:

- Bán heo.
- Bán cây/cám/phân dư.
- Thưởng cột mốc một lần.

Nguồn tiền ra:

- Heo, thức ăn, vật tư.
- Công trình và đất.
- Lương và vận hành.
- Điều trị, phí giao dịch.

Không dùng chi phí vô hình. Mọi khoản trừ đáng kể xuất hiện trong nhật ký giao dịch.

### 25.3 Biến số cần telemetry/playtest

- Thời gian đến lứa bán đầu.
- Tỷ lệ thời gian thao tác lặp lại.
- Chi phí thức ăn/kg tăng trọng.
- Lợi nhuận mỗi lứa và tỷ lệ save thiếu tiền.
- Số cảnh báo/ngày game.
- Tỷ lệ người chơi dùng nhân công, trồng cây và phối cám.
- Số heo tối đa trước khi FPS hoặc UI khó quản lý.

Telemetry online không thuộc dự án hiện tại; số liệu có thể thu bằng log cục bộ trong build kiểm thử.

## 26. Khó khăn và khả năng tiếp cận

### 26.1 Preset **[GXN]**

| Preset | Kinh tế | Nhu cầu | Giá thị trường |
|---|---|---|---|
| Relaxed | Giá bán cao hơn 15% | Giảm chậm hơn 25% | Biến động thấp |
| Normal | Chuẩn | Chuẩn | Chuẩn |
| Business | Chi phí cao hơn 10% | Chuẩn | Biến động cao hơn nhưng có giới hạn |

### 26.2 Tùy chọn tiếp cận

- Scale UI và cỡ chữ.
- Chế độ màu thân thiện với mù màu.
- Giảm chuyển động camera và hiệu ứng.
- Đổi phím điều khiển.
- Tạm dừng khi mở menu.
- Tắt tiếng heo lặp lại hoặc giảm tần suất.

## 27. Phạm vi prototype hiện tại

Prototype phải ưu tiên gameplay đã có trong `docs/GAME_DESIGN.md` và `docs/SPRINTS.md`:

- Một map trang trại.
- Camera isometric.
- Ít nhất hai heo.
- Idle, đi lại và tìm máng ăn.
- Tương tác cho ăn.
- Chọn heo và xem đói cơ bản.

Không đưa trồng trọt, nhân công, kinh tế động hoặc sinh sản vào prototype nếu các tiêu chí nền chưa ổn định.

## 28. MVP đề xuất

### 28.1 Bắt buộc

- Trang trại 3D chơi được, camera và UI cơ bản.
- 20 heo hoạt động ổn định trên máy mục tiêu.
- Cá thể heo, vòng đời, cân nặng và tăng trưởng dựa trên chăm sóc.
- Đói, khát, sức khỏe, sạch sẽ và stress đơn giản.
- Cho ăn, nước, tắm và dọn chuồng.
- Sinh sản cơ bản, thai kỳ nén và heo con.
- Tiền, inventory kg, shop và mua/bán heo theo kg.
- Đặt chuồng, máng, kho và một số trang trí.
- Một nhân công đa năng với hàng đợi việc.
- Bắp, lúa, đậu nành và một máy phối cám đơn giản.
- Save/load có version và autosave.
- Âm thanh cơ bản, tutorial ngắn và báo cáo lợi nhuận lứa.

### 28.2 Hoãn sau MVP

- Bệnh chi tiết, tiêm phòng và dịch bệnh.
- Di truyền/phả hệ sâu.
- Nhiều giống heo với model riêng.
- Mùa và thời tiết ảnh hưởng mạnh.
- Máy móc/xe điều khiển được.
- Hư hỏng nguyên liệu theo lô.
- Nhiều trang trại hoặc chuỗi cung ứng.
- Quy mô hàng nghìn heo.
- Vay vốn, hợp đồng kỳ hạn và phá sản.
- Offline progression, cloud save, multiplayer hoặc backend.

## 29. Lộ trình hệ thống

| Giai đoạn | Kết quả chơi được |
|---|---|
| 0. Thiết kế | Luật chơi, dữ liệu và tiêu chí được xác nhận |
| 1. Nền tảng | Map, camera, thời gian, UI khung, save skeleton |
| 2. Heo sống | AI, animation, nhu cầu, tăng trưởng |
| 3. Chăm sóc | Ăn, uống, tắm, vệ sinh, sức khỏe đơn giản |
| 4. Kinh tế | Tiền, kho, mua/bán theo kg, báo cáo |
| 5. Xây dựng | Chuồng, máng, kho, placement và nâng cấp |
| 6. Sinh sản | Thai kỳ, sinh con, di truyền nhẹ |
| 7. Nhân công | Hàng đợi việc, thuê người, tự động hóa cơ bản |
| 8. Trồng và cám | Bắp/lúa/đậu, thu hoạch, phối trộn |
| 9. Hoàn thiện MVP | Cân bằng, tutorial, âm thanh, hiệu năng và QA |

Lộ trình này là hướng thiết kế; chưa tự động thay thế các sprint/ticket hiện có.

## 30. Tiêu chí nghiệm thu MVP

### 30.1 Vòng đời và cá thể

- Mỗi heo có ID ổn định và dữ liệu riêng sau save/load.
- Heo chuyển giai đoạn đúng theo thời gian mô phỏng và điều kiện chăm sóc.
- Cân nặng chỉ tăng trong giới hạn cấu hình; chăm kém làm chậm rõ ràng.
- Hai heo cùng tuổi được chăm khác nhau có thể đạt cân nặng khác nhau. Heo bị ốm tăng cân chậm hơn, giữ kích thước đã đạt và tiếp tục tăng trưởng khi hồi phục nếu còn trong giai đoạn tăng cân.
- Hình ảnh/collision thay đổi mà không làm heo kẹt hoặc đi xuyên chuồng.

### 30.2 Chăm sóc

- Heo tự tìm máng có chỗ khi đói/khát và xử lý được mục tiêu bị mất.
- Cho ăn, uống, tắm và dọn chuồng cập nhật đúng tài nguyên và trạng thái.
- Khi tới lịch tắm, lời nhắc cho phép hoãn hoặc giao việc. Chọn tắm khi heo đang chơi, ăn hay ngủ sẽ đưa lệnh vào hàng đợi và chỉ mở góc cận khi heo sẵn sàng.
- Xịt đúng vệt bùn mới xóa vệt. Hoàn tất cập nhật độ sạch một lần. Hoàn tất và hủy đều trả camera, điều khiển và heo về trạng thái phù hợp. Nhân công thực hiện mà không đổi camera người chơi.
- Bảng heo hiển thị hạnh phúc và lý do khi thấp. Sau khi cải thiện điều kiện gây giảm hạnh phúc, chỉ số phục hồi dần theo thời gian mô phỏng.
- Không có lượng thức ăn/nước âm hoặc vượt sức chứa.
- Bỏ bê tạo hậu quả có thể phục hồi; heo không chết trong MVP.

### 30.3 Sinh sản

- Chỉ heo đủ điều kiện mới phối giống.
- Thai kỳ tiến triển theo simulation time, có ngày dự sinh và save/load đúng.
- Sinh con không vượt giới hạn an toàn hoặc làm mất cá thể.
- Con non nhận cha/mẹ và biến thể di truyền trong giới hạn cấu hình.

### 30.4 Trồng trọt và cám

- Bắp, lúa và đậu đi qua đủ giai đoạn gieo–chăm–thu hoạch.
- Năng suất phản ánh nước/phân trong giới hạn đã định.
- Chế biến trừ đúng đầu vào, tôn trọng công suất và cộng đúng cám đầu ra.
- Không công thức nào tạo tài nguyên hoặc lợi nhuận vô hạn qua vòng mua–bán.

### 30.5 Nhân công

- Nhân công nhận việc theo ưu tiên, giữ mục tiêu và không trùng việc độc quyền.
- Thiếu đường đi/tài nguyên làm việc thất bại an toàn, giải phóng giữ chỗ và báo lý do.
- Lương trừ đúng một lần mỗi kỳ; nhân công không tự bán hoặc mua ngoài quyền được cấp.

### 30.6 Kinh tế

- Mọi giao dịch hiển thị kg, giá/kg, hệ số, phí và tổng trước xác nhận.
- Giao dịch nguyên tử; số dư và inventory không âm.
- Giá nằm trong biên cấu hình và lịch sử giá được lưu/tải.
- Báo cáo lứa khớp với nhật ký giao dịch trong sai số làm tròn cho phép.

### 30.7 Xây dựng

- Preview, xoay, hủy và xác nhận hoạt động.
- Không đặt ngoài biên, chồng va chạm hoặc khi thiếu tiền.
- Đặt thất bại không trừ tiền; xóa/bán cần xác nhận.

### 30.8 Save/load

- Save đang chơi rồi tải lại khôi phục heo, cây, công trình, tiền, kho, thị trường và thời gian.
- File hỏng không làm crash và bản save hợp lệ trước được giữ lại.
- Dữ liệu cũ được migrate hoặc từ chối với thông báo rõ; không âm thầm mất dữ liệu.

### 30.9 Hiệu năng và ổn định

- 60 FPS mục tiêu với 20 heo trên máy tham chiếu được xác định trước QA.
- Không parser error, lỗi scene load hoặc runtime error lặp lại trong luồng MVP.
- AI không cập nhật quyết định toàn đàn mỗi frame.
- Chơi liên tục 30 phút, save/load nhiều lần và tăng tốc thời gian không làm sai trạng thái.

### 30.10 Trải nghiệm

- Người chơi mới hoàn tất tutorial cho ăn, tắm và bán thử mà không cần đọc tài liệu ngoài game.
- Cảnh báo chỉ rõ vấn đề và hành động khắc phục.
- Một phiên 10–30 phút có tiến triển nhìn thấy được.
- Gameplay giữ cảm giác thư giãn ngay cả khi kinh tế vận hành kém.

## 31. Kịch bản kiểm thử trọng yếu

1. Hết cám trong khi nhiều heo cùng tìm máng.
2. Máng bị xóa hoặc di chuyển khi heo đang tới.
3. Save giữa lúc heo ăn, heo mang thai và nhân công đang làm.
4. Sinh con khi chuồng vừa đạt công suất.
5. Bán heo đúng lúc giá thị trường cập nhật.
6. Mua tài nguyên vừa bằng sức chứa kho và mua vượt 1 kg.
7. Tăng tốc 4× qua mốc tăng trưởng, thu hoạch và trả lương.
8. Nhân công không có đường tới mục tiêu.
9. Hai nhân công tranh cùng một công việc.
10. Load save thiếu trường mới sau khi tăng `save_version`.
11. Người chơi còn rất ít tiền nhưng đàn cần thức ăn.
12. Chuyển heo giữa chuồng làm một chuồng vượt công suất.

## 32. Giả định và quyết định chưa xác nhận

Các mục sau không được coi là luật cuối cùng cho đến khi chủ dự án duyệt:

| ID | Đề xuất hiện tại | Tác động cần xác nhận |
|---|---|---|
| D-01 | 1 ngày game = 8 phút ở 1× | Nhịp toàn bộ game |
| D-02 | Normal quy đổi 1 ngày game = 3 ngày sinh học | Độ dài vòng đời và thai kỳ |
| D-03 | Đơn vị tiền là Farm Coins, không neo VND | Cảm giác kinh tế và UI |
| D-04 | Người chơi không điều khiển nhân vật người | Tương tác và camera |
| D-05 | Heo không chết vì bỏ bê trong MVP | Mức độ cozy/chân thực |
| D-06 | 4–10 heo con/lứa trong gameplay | Tốc độ tăng population |
| D-07 | MVP bao gồm trồng trọt, một nhân công và phối cám | Quy mô và thời gian phát triển |
| D-08 | Giá thị trường biến động trong biên 80–125% | Rủi ro kinh doanh |
| D-09 | Có gói cứu trợ khi thiếu tiền mua cám | Chống bế tắc |
| D-10 | Autosave mỗi đầu ngày game hoặc 10 phút thật | Trải nghiệm và I/O |
| D-11 | Ba preset Relaxed/Normal/Business | Phạm vi UI/cân bằng |
| D-12 | Quy mô MVP tối đa thực tế khoảng 20–50 heo | Mục tiêu hiệu năng và UX |

## 33. Các điểm đã quyết định theo định hướng hiện tại

- Chơi đơn, desktop, không backend/database/networking.
- Godot 4.x, GDScript, Forward+.
- Camera isometric, quản lý trực tiếp qua UI; chưa cần nhân vật điều khiển.
- Heo là loài duy nhất trong MVP.
- Save cục bộ dưới `user://`, có version.
- Mua bán heo theo kg, giao dịch phi đồ họa.
- Gameplay ưu tiên cozy; không chết vì bỏ bê trong MVP.
- Hệ thống dùng dữ liệu cấu hình và signal; không cần event bus toàn cục.
- Không thêm multiplayer, cloud, blockchain, tiền thật hoặc AI học máy.

## 34. Nguồn thực tế tham chiếu

Các nguồn dưới đây chỉ hỗ trợ những mốc **[TT]**; thông số **[GL]** vẫn phải được playtest:

- [MSD Veterinary Manual — The Reproductive System in Animals](https://www.msdvetmanual.com/reproductive-system/reproductive-system-introduction/the-reproductive-system-in-animals): thai kỳ heo khoảng 114 ngày, chu kỳ động dục khoảng 21 ngày và tuổi thành thục tham chiếu.
- [GOV.UK — Code of practice for the welfare of pigs](https://www.gov.uk/government/publications/pigs-on-farm-welfare/caring-for-pigs): cai sữa, tiếp cận thức ăn/nước, nhu cầu nước tham chiếu và phúc lợi.
- [MSD Veterinary Manual — Feeding Levels and Practices in Pigs](https://www.msdvetmanual.com/management-and-nutrition/nutrition-pigs/feeding-levels-and-practices-in-pigs): quản lý thức ăn theo giai đoạn cai sữa và tăng trưởng.
- [University of Minnesota Extension — Formulating farm-specific swine diets](https://extension.umn.edu/agriculture/animals-and-livestock/swine/formulating-farm-specific-swine-diets): vai trò của nước, khẩu phần và sự khác biệt theo giai đoạn.

## 35. Quy tắc thay đổi tài liệu

- Mọi thay đổi làm khác gameplay, cấu trúc save, công thức kinh tế hoặc tiêu chí nghiệm thu phải cập nhật tài liệu này và ticket liên quan.
- Giá trị cân bằng có thể thay đổi qua playtest nhưng phải giữ nhãn **[GL]**.
- Khi một quyết định ở mục 32 được duyệt, chuyển nó vào mục 33 hoặc phần hệ thống tương ứng và ghi ngày/quyết định.
- Không triển khai đồng loạt toàn bộ GDD. Chỉ ticket đang được phê duyệt mới cho phép thay đổi code.
- Nếu GDD mâu thuẫn với trải nghiệm cozy trong `docs/GAME_DESIGN.md`, ưu tiên trải nghiệm cozy cho đến khi có quyết định rõ ràng.
