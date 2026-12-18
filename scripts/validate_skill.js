#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "369",
  "slug": "hpe-child-safety-school-protection",
  "title": "Quy chế an toàn học đường, bảo vệ trẻ em và xử lý tình huống khẩn cấp",
  "description": "Xây dựng Quy chế an toàn học đường, phòng chống bạo lực/xâm hại trẻ em, quy trình giao nhận trẻ an toàn, kiểm soát an toàn thực phẩm - y tế học đường và kịch bản ứng phó khẩn cấp tại trường học, trung tâm kỹ năng.",
  "category": "Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Đặc điểm cơ sở giáo dục",
      "detail": "Độ tuổi học sinh (mầm non, tiểu học, THCS/THPT), quy mô học sinh, có bán trú hay xe đưa đón không."
    },
    {
      "field": "Sơ đồ khuôn viên & Điểm rủi ro",
      "detail": "Cổng ra vào, cầu thang, ban công, bếp ăn, hồ bơi/sân chơi, hệ thống camera giám sát và trang thiết bị PCCC."
    },
    {
      "field": "Cơ cấu nhân sự phụ trách",
      "detail": "Ban Giám hiệu, giáo viên, bảo vệ, nhân viên y tế học đường, lái xe và giám sát xe buýt."
    },
    {
      "field": "Đầu mối liên hệ khẩn cấp",
      "detail": "Số điện thoại công an khu vực, PCCC (114), cấp cứu (115), tổng đài bảo vệ trẻ em (111) và bệnh viện gần nhất."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra an toàn vật lý và loại bỏ điểm mù nguy hiểm",
      "actions": [
        "Rà soát toàn bộ khuôn viên theo Checklist trường học an toàn: lan can cầu thang/cửa sổ tầng cao có lưới/song chắn an toàn, ổ điện có nắp che, góc nhọn được bọc, sàn nhà vệ sinh chống trơn trượt.",
        "Lắp đặt camera giám sát tại các khu vực chung, cổng ra vào, hành lang (tránh khu vực riêng tư nhà vệ sinh/thay đồ) và kiểm tra định kỳ hàng tuần."
      ]
    },
    {
      "stepTitle": "Ban hành Quy tắc ứng xử Bảo vệ trẻ em (Child Safeguarding Policy)",
      "actions": [
        "Yêu cầu toàn bộ nhân sự (kể cả bảo vệ, lao công, lái xe, giáo viên thỉnh giảng) ký Cam kết Quy tắc ứng xử bảo vệ trẻ em và nộp Lý lịch tư pháp khi tuyển dụng.",
        "Quy định nghiêm ngặt nguyên tắc 'Không ở một mình trong phòng kín không cửa sổ kính với 1 trẻ' và tuyệt đối cấm mọi hình thức trừng phạt thể xác hay sỉ nhục tinh thần."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa quy trình Giao nhận trẻ và Kiểm soát xe đưa đón",
      "actions": [
        "Áp dụng thẻ đón học sinh (hoặc xác thực khuôn mặt/OTP trên app); chỉ giao trẻ cho phụ huynh hoặc người được ủy quyền bằng văn bản có CMND/CCCD đối chiếu.",
        "Với xe đưa đón: thực hiện quy trình kiểm đếm 2 lớp (giáo viên phụ trách xe điểm danh khi lên/xuống -> tài xế kiểm tra lại toàn bộ các hàng ghế từ đầu đến cuối xe trước khi khóa cửa)."
      ]
    },
    {
      "stepTitle": "Kiểm soát Y tế học đường, Dị ứng thực phẩm và An toàn bán trú",
      "actions": [
        "Lập hồ sơ sức khỏe đầu năm ghi nhận rõ học sinh có tiền sử dị ứng thực phẩm/thuốc, hen suyễn, động kinh để gắn nhãn cảnh báo tại bếp ăn và lớp học.",
        "Thực hiện lưu mẫu thức ăn 24 giờ theo quy định ATTP và trang bị phòng y tế đủ cơ số thuốc sơ cứu ban đầu."
      ]
    },
    {
      "stepTitle": "Xây dựng Kịch bản ứng phó khẩn cấp và Diễn tập định kỳ",
      "actions": [
        "Soạn thẻ quy trình xử lý nhanh (SOP 1 trang) cho 5 tình huống: Cháy nổ/Thoát hiểm; Tai nạn chấn thương nặng; Nghi ngờ ngộ độc thực phẩm; Phát hiện người lạ/Thất lạc trẻ; Phản ánh bạo lực/xâm hại.",
        "Tổ chức diễn tập thoát hiểm PCCC và sơ cấp cứu cho giáo viên, học sinh tối thiểu 1 lần/học kỳ; thiết lập quy trình thông báo cho phụ huynh minh bạch, kịp thời."
      ]
    }
  ],
  "rules": [
    "Quy tắc kiểm đếm xe đưa đón 2+1: Điểm danh khi lên xe + Điểm danh khi xuống xe + Kiểm tra thực tế từng hàng ghế và dán bảng 'Đã kiểm tra không còn trẻ' ở kính sau xe.",
    "Nguyên tắc Minh bạch Không gian (Two-Adult / Visibility Rule): Mọi hoạt động trao đổi riêng hoặc hỗ trợ trẻ phải diễn ra ở nơi có tầm nhìn mở (cửa kính trong suốt) hoặc có sự hiện diện của người lớn thứ hai.",
    "Thời hạn kích hoạt quy trình khẩn cấp khi mất liên lạc/thất lạc trẻ: Trong vòng <= 05 phút kể từ khi phát hiện thiếu học sinh, phải phong tỏa cổng trường, rà soát camera và báo ngay cho Ban Giám hiệu + Phụ huynh."
  ],
  "pitfalls": [
    "Giao trẻ cho người quen đến đón giúp qua lời nhắn miệng vội vàng mà không có xác nhận chính thức từ phụ huynh.",
    "Không kiểm tra lý lịch tư pháp và không đào tạo quy tắc bảo vệ trẻ em cho nhân sự thuê ngoài (bảo vệ, lái xe, giáo viên ngoại khóa).",
    "Lúng túng, che giấu thông tin khi xảy ra sự cố thương tích hoặc bạo lực học đường thay vì xử lý y tế và phối hợp minh bạch với phụ huynh."
  ],
  "checklist": [
    "Bộ Quy chế An toàn học đường & Chính sách Bảo vệ trẻ em (Child Safeguarding Policy) kèm Bản cam kết nhân sự.",
    "Checklist kiểm tra an toàn cơ sở vật chất hàng tuần/tháng theo Thông tư 18/2023/TT-BGDĐT.",
    "Quy trình chuẩn Giao nhận trẻ tại cổng trường và Quy trình kiểm soát xe đưa đón 2+1.",
    "Sổ tay Kịch bản ứng phó 5 tình huống khẩn cấp kèm danh bạ liên hệ khẩn (111, 113, 114, 115)."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
