# Lab L2 · answers.md (TH)

ชื่อ-สกุล: วงศธร อยู่แก้ว
รหัสนักศึกษา: 67111427
ลิงก์ repo: https://github.com/Agent00PED/lab02_grade

## Q1 · ลำดับเงื่อนไข
ทำไม if ใน `gradeFor()` ต้องเรียงจาก A ลงมา? ถ้าย้าย `if (score >= 50) return 'D';` ขึ้นเป็นบรรทัดแรก `gradeFor(85)` จะได้อะไร? และทำไมคะแนน 101 ต้อง throw แทนการคืน F?
- if จะไล่เช็กจากบนลงล่าง และทันทีที่เจอเงื่อนไขที่เป็นจริง ก็จะคืนค่าและจบฟังก์ชันนั้นทันที จึงต้องเรียงจากเกณฑ์สูงสุดลงมา
- ถ้าย้าย if (score >= 50) return 'D'; ขึ้นเป็นบรรทัดแรก gradeFor(85) จะได้ D เพราะ 85 >= 50 เป็นจริง บรรทัดของ A จึงไม่ถูกตรวจ
- 101 อยู่นอกช่วง 0-100 จึงเป็นข้อมูลผิด การ throw error ออก ทำให้รู้ได้ทันทีและกลับไปแก้ที่ต้นเหตุได้

## Q2 · null safety
ทำไม `nickname` เป็น `String?` แต่ `name` เป็น `String`? `nickname ?? name` ให้ค่าอะไรกับนักศึกษาแต่ละคนในแอปของคุณ?
- name เป็น String เพราะนักศึกษาทุกคนต้องมีชื่อ เป็น null ไม่ได้ ส่วน nickname เป็น String? เพราะบางคนอาจจะไม่มีชื่อเล่น เลยยอมให้เป็น null ได้
- nickname ?? name คือ ถ้า nickname ไม่เป็น null ให้ใช้ nickname ถ้าเป็น null ให้ใช้ name
- ค่าที่นักศึกษาแต่ละคนได้ในแอป
    - name: Nok Srisuk | nickname: null | result: Nok Srisuk
    - name: Somchai Jaidee | nickname: Chai | result: Chai
    - name: Supitcha Wongsawat-Rattanaporn Na Ayutthaya | nickname: null | result: Supitcha Wongsawat-Rattanaporn Na Ayutthaya
    	
## Q3 · Layout
ตอนลบ `Expanded` รอบชื่อ คุณเห็นอะไร (คัดลอกข้อความ error) และเพราะอะไร? `LayoutBuilder` ใช้ค่าอะไรเลือก Row หรือ Column และทำไมดีกว่ากำหนดความกว้างตายตัว?
- ข้อความ error: `A RenderFlex overflowed by 25 pixels on the right.` และเห็นแถบเหลืองดำที่ขอบขวาของการ์ด สาเหตุ เพราะ Row ไม่จำกัดความกว้าง พอไม่ได้ครอบด้วย Expanded ชื่อยาวจึงพยายามวางในบรรทัดเดียวจนเกินพื้นที่ พอใส่ Expanded กลับ คอลัมน์ชื่อก็จะได้ความกว้างพื้นที่ที่เหลือหลังหัก CircleAvatar กับ SizedBox ข้อความจึงขึ้นบรรทัดใหม่ได้
- LayoutBuilder ใช้ box.maxWidth โดยถ้ามากกว่า 600 ใช้ Row ไม่เกิน 600 ใช้ Column และดีกว่ากำหนดความกว้างตายตัว เพราะปรับตามพื้นที่จริง สามารถรองรับได้หลายขนาด การหมุนจอ และการแบ่งหน้าจอได้ 

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | score ของ Nok = 85 (ค่าเดิม) | วงกลมแสดง A | วงกลมแสดง A, Average: 71.3 · B |
| Boundary | แก้เป็น 80 แล้วกด r | A | A, Average: 69.7 · C+ |
| Boundary | แก้เป็น 79.9 แล้วกด r | B+ | B+, Average: 69.6 · C+ |
| Boundary | แก้เป็น 49.9 แล้วกด r | F | F, Average: 59.6 · D+ |
| Failure | แก้เป็น 101 แล้วกด r | จอแดง RangeError (แล้วแก้กลับเป็น 85) | การ์ดของ Nok เป็นจอแดง “RangeError (score): Invalid value: Not in inclusive range 0..100: 101.0” และมีแถบเหลืองดำด้านล่าง แก้กลับเป็น 85 แล้ว |
| Layout | หมุนจอเป็นแนวนอน | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ | การ์ด 3 ใบอยู่แถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ |
| Automated | `flutter test` | “All tests passed!” | All tests passed! (12 ข้อ) |

## การใช้ AI
- ใช้ Claude เตรียมโปรเจกต์ ให้ตัวอย่างโค้ด `grade.dart` และ `main.dart` พร้อมคำอธิบาย ตรวจโค้ดและเทสต์ หาสาเหตุ error (วงเล็บเกิน, การ์ดยืดในแนวนอน, จอ emulator มืด)
