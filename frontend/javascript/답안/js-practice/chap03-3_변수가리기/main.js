// 변수 가리기 바로잡기
// 블록 안의 변수가 바깥 변수를 바꾸지 않도록 고친다.
// TODO: var를 알맞은 키워드로 바꿔 기대 출력이 나오게 한다. console.log 줄은 고치지 않는다.
let message = '영업 중';
const hour = 22;

if (hour >= 21) {
    let message = '마감';
    console.log(`블록 안: ${message}`);
}
console.log(`블록 밖: ${message}`);

for (let i = 1; i <= 2; i++) {
    console.log(`${i}번 테이블 정리`);
}
console.log(`반복문 밖에서 i: ${typeof i}`);
