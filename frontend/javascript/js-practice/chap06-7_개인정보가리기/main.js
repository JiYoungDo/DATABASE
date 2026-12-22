// 개인 정보 가리기
// 주문 내역 화면에 손님 이름과 전화번호를 일부만 보여 준다.

// TODO 1: maskName(name)을 만든다.
//  - 두 글자 이름은 첫 글자만 남긴다. 예: '허준' → '허*'
//  - 세 글자 이상은 첫 글자와 마지막 글자만 남긴다. 예: '세종대왕' → '세**왕'


// TODO 2: maskPhone(phone)을 만든다. 가운데 번호를 같은 길이의 *로 바꾼다.
//  - 예: '010-1234-5678' → '010-****-5678', '02-345-6789' → '02-***-6789'


// 아래 코드는 고치지 않는다.
console.log(maskName('허준'));
console.log(maskName('이순신'));
console.log(maskName('세종대왕'));
console.log(maskPhone('010-1234-5678'));
console.log(maskPhone('02-345-6789'));
