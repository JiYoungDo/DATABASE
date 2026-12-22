// 한 번만 실행하는 함수
// once(fn)은 fn을 처음 한 번만 실행하는 새 함수를 돌려준다.
//  - 두 번째 호출부터는 fn을 실행하지 않고 「이미 받았습니다」를 출력한다.
//  - once로 만든 함수마다 실행 여부를 따로 기억한다.

// TODO: once 함수를 작성한다.
function once(fn) {
    let done = false;
    return function () {
        if (done) {
            console.log('이미 받았습니다');
            return;
        }
        done = true;
        fn();
    };
}

// 아래 코드는 고치지 않는다.
const giveWelcomeCoupon = once(() => console.log('첫 주문 쿠폰 발급'));
const giveBirthdayCoupon = once(() => console.log('생일 쿠폰 발급'));

giveWelcomeCoupon();
giveWelcomeCoupon();
giveBirthdayCoupon();
giveWelcomeCoupon();
