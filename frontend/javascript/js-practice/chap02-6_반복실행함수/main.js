// 반복 실행 함수
// repeat(count, callback)은 1부터 count까지의 번호로 callback을 한 번씩 호출한다.

// TODO 1: repeat 함수를 작성한다.
function repeat(count, callack){
    for(let i = 1; i <= count; i++){
        callback(i);
    }
}

// TODO 2: repeat으로 「1번 손님 입장」부터 「3번 손님 입장」까지 출력한다. 콜백은 화살표 함수로 넘긴다.
repeat(3, (number) => {
    console.log(`${number}번 손님 입장`);
});

// TODO 3: repeat으로 「쿠폰 100번 발급」, 「쿠폰 200번 발급」을 출력한다.
repeat(2, (number) => {
    console.log(`쿠폰 ${number * 100}번 발급`);
});
