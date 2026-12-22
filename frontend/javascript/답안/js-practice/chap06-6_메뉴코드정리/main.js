// 메뉴 코드 정리
// 직원들이 입력한 메뉴 코드의 모양이 제각각이다.
// 모든 코드를 「영문 대문자-숫자 세 자리」 모양으로 맞춘다. 예: ' cf-1 ' → 'CF-001'
const rawCodes = ['  cf-1 ', 'TEA-12', ' de-3', 'Cf-105'];

// TODO 1: 코드 한 개를 받아 정리한 코드를 돌려주는 normalizeCode 화살표 함수를 만든다.
//         앞뒤 공백 지우기, 대문자로 바꾸기, '-'로 나누기, 숫자 세 자리 맞추기를 차례로 한다.
const normalizeCode = (code) => {
    const parts = code.trim().toUpperCase().split('-');
    return `${parts[0]}-${parts[1].padStart(3, '0')}`;
};

// TODO 2: map과 normalizeCode로 정리한 코드 배열 codes를 만든다.
const codes = rawCodes.map(normalizeCode);

console.log(codes);

// TODO 3: codes 가운데 'CF'로 시작하는 코드만 골라 「커피 코드: CF-001, CF-105」 모양으로 출력한다.
const coffeeCodes = codes.filter((code) => code.startsWith('CF'));
console.log(`커피 코드: ${coffeeCodes.join(', ')}`);
