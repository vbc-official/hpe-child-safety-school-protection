#!/usr/bin/env python3
"""Python runner and input validator for hpe-child-safety-school-protection."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
