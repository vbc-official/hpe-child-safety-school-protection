#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="369"
SKILL_SLUG="hpe-child-safety-school-protection"
REPO_URL="https://github.com/vbc-official/hpe-child-safety-school-protection.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Đặc điểm cơ sở giáo dục" "Độ tuổi học sinh (mầm non, tiểu học, THCS/THPT), quy mô học sinh, có bán trú hay xe đưa đón không."
  printf '  - %s: %s\n' "Sơ đồ khuôn viên & Điểm rủi ro" "Cổng ra vào, cầu thang, ban công, bếp ăn, hồ bơi/sân chơi, hệ thống camera giám sát và trang thiết bị PCCC."
  printf '  - %s: %s\n' "Cơ cấu nhân sự phụ trách" "Ban Giám hiệu, giáo viên, bảo vệ, nhân viên y tế học đường, lái xe và giám sát xe buýt."
  printf '  - %s: %s\n' "Đầu mối liên hệ khẩn cấp" "Số điện thoại công an khu vực, PCCC (114), cấp cứu (115), tổng đài bảo vệ trẻ em (111) và bệnh viện gần nhất."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ Quy chế An toàn học đường & Chính sách Bảo vệ trẻ em (Child Safeguarding Policy) kèm Bản cam kết nhân sự."
  printf '%s\n' "2. [ ] Checklist kiểm tra an toàn cơ sở vật chất hàng tuần/tháng theo Thông tư 18/2023/TT-BGDĐT."
  printf '%s\n' "3. [ ] Quy trình chuẩn Giao nhận trẻ tại cổng trường và Quy trình kiểm soát xe đưa đón 2+1."
  printf '%s\n' "4. [ ] Sổ tay Kịch bản ứng phó 5 tình huống khẩn cấp kèm danh bạ liên hệ khẩn (111, 113, 114, 115)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra an toàn vật lý và loại bỏ điểm mù nguy hiểm"
  printf '   - %s\n' "Rà soát toàn bộ khuôn viên theo Checklist trường học an toàn: lan can cầu thang/cửa sổ tầng cao có lưới/song chắn an toàn, ổ điện có nắp che, góc nhọn được bọc, sàn nhà vệ sinh chống trơn trượt."
  printf '   - %s\n' "Lắp đặt camera giám sát tại các khu vực chung, cổng ra vào, hành lang (tránh khu vực riêng tư nhà vệ sinh/thay đồ) và kiểm tra định kỳ hàng tuần."
  printf '%s\n' "2. Ban hành Quy tắc ứng xử Bảo vệ trẻ em (Child Safeguarding Policy)"
  printf '   - %s\n' "Yêu cầu toàn bộ nhân sự (kể cả bảo vệ, lao công, lái xe, giáo viên thỉnh giảng) ký Cam kết Quy tắc ứng xử bảo vệ trẻ em và nộp Lý lịch tư pháp khi tuyển dụng."
  printf '   - %s\n' "Quy định nghiêm ngặt nguyên tắc 'Không ở một mình trong phòng kín không cửa sổ kính với 1 trẻ' và tuyệt đối cấm mọi hình thức trừng phạt thể xác hay sỉ nhục tinh thần."
  printf '%s\n' "3. Chuẩn hóa quy trình Giao nhận trẻ và Kiểm soát xe đưa đón"
  printf '   - %s\n' "Áp dụng thẻ đón học sinh (hoặc xác thực khuôn mặt/OTP trên app); chỉ giao trẻ cho phụ huynh hoặc người được ủy quyền bằng văn bản có CMND/CCCD đối chiếu."
  printf '   - %s\n' "Với xe đưa đón: thực hiện quy trình kiểm đếm 2 lớp (giáo viên phụ trách xe điểm danh khi lên/xuống -> tài xế kiểm tra lại toàn bộ các hàng ghế từ đầu đến cuối xe trước khi khóa cửa)."
  printf '%s\n' "4. Kiểm soát Y tế học đường, Dị ứng thực phẩm và An toàn bán trú"
  printf '   - %s\n' "Lập hồ sơ sức khỏe đầu năm ghi nhận rõ học sinh có tiền sử dị ứng thực phẩm/thuốc, hen suyễn, động kinh để gắn nhãn cảnh báo tại bếp ăn và lớp học."
  printf '   - %s\n' "Thực hiện lưu mẫu thức ăn 24 giờ theo quy định ATTP và trang bị phòng y tế đủ cơ số thuốc sơ cứu ban đầu."
  printf '%s\n' "5. Xây dựng Kịch bản ứng phó khẩn cấp và Diễn tập định kỳ"
  printf '   - %s\n' "Soạn thẻ quy trình xử lý nhanh (SOP 1 trang) cho 5 tình huống: Cháy nổ/Thoát hiểm; Tai nạn chấn thương nặng; Nghi ngờ ngộ độc thực phẩm; Phát hiện người lạ/Thất lạc trẻ; Phản ánh bạo lực/xâm hại."
  printf '   - %s\n' "Tổ chức diễn tập thoát hiểm PCCC và sơ cấp cứu cho giáo viên, học sinh tối thiểu 1 lần/học kỳ; thiết lập quy trình thông báo cho phụ huynh minh bạch, kịp thời."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc kiểm đếm xe đưa đón 2+1: Điểm danh khi lên xe + Điểm danh khi xuống xe + Kiểm tra thực tế từng hàng ghế và dán bảng 'Đã kiểm tra không còn trẻ' ở kính sau xe."
  printf '  * %s\n' "Nguyên tắc Minh bạch Không gian (Two-Adult / Visibility Rule): Mọi hoạt động trao đổi riêng hoặc hỗ trợ trẻ phải diễn ra ở nơi có tầm nhìn mở (cửa kính trong suốt) hoặc có sự hiện diện của người lớn thứ hai."
  printf '  * %s\n' "Thời hạn kích hoạt quy trình khẩn cấp khi mất liên lạc/thất lạc trẻ: Trong vòng <= 05 phút kể từ khi phát hiện thiếu học sinh, phải phong tỏa cổng trường, rà soát camera và báo ngay cho Ban Giám hiệu + Phụ huynh."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
