// 쿠폰 유효 기간
// 발급일부터 30일 뒤까지 쓸 수 있는 쿠폰이다.
const issuedAt = new Date(2026, 11, 22); // 2026년 12월 22일
const days = ['일', '월', '화', '수', '목', '금', '토'];

// TODO 1: Date 객체를 받아 「2026-12-22(화)」 모양의 문자열을 돌려주는 formatDate 함수를 만든다.
//         월과 일은 두 자리로 맞춘다.
function formatDate(date) {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    return `${year}-${month}-${day}(${days[date.getDay()]})`;
}

// TODO 2: issuedAt은 그대로 두고, 30일 뒤 날짜를 담은 새 Date 객체 expiresAt을 만든다.
const expiresAt = new Date(issuedAt);
expiresAt.setDate(expiresAt.getDate() + 30);

console.log(`발급일: ${formatDate(issuedAt)}`);
console.log(`만료일: ${formatDate(expiresAt)}`);

// TODO 3: 2027년 1월 10일 기준으로 만료일까지 남은 날 수를 구해 「남은 기간 11일」 모양으로 출력한다.
//         날짜끼리 빼면 밀리초 차이가 나온다.
const today = new Date(2027, 0, 10);
const leftDays = (expiresAt - today) / (1000 * 60 * 60 * 24);
console.log(`남은 기간 ${leftDays}일`);
