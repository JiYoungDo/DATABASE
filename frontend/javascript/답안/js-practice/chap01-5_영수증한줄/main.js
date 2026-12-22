// 영수증 한 줄 출력
const menuName = '아메리카노';
const price = 4500;
const inputQuantity = '2'; // 입력창에서 받은 값은 문자열이다.

// TODO 1: inputQuantity를 숫자로 바꿔 quantity 상수에 담는다.
const quantity = Number(inputQuantity);

// TODO 2: price와 quantity를 곱해 total 상수에 담는다.
const total = price * quantity;

// TODO 3: 템플릿 리터럴로 「아메리카노 x 2 = 9000원」 모양의 문자열을 line 상수에 담는다.
const line = `${menuName} x ${quantity} = ${total}원`;

console.log(line);
console.log(typeof inputQuantity, typeof quantity, typeof line);
