// 회원 포인트 객체
// TODO: member 객체를 만든다.
//  - name: '세종', point: 0
//  - addPoint(amount): point에 amount를 더한다.
//  - usePoint(amount): point가 amount보다 적으면 「포인트 부족: 지금 300점」을 출력하고, 아니면 point에서 뺀다.
//  - getInfo(): 「세종 회원: 300점」 모양의 문자열을 돌려준다.
//  - 메서드는 메서드 축약 표현으로 쓰고, 자기 프로퍼티는 this로 읽는다.
const member = {
    name: '세종',
    point: 0,
    addPoint(amount) {
        this.point += amount;
    },
    usePoint(amount) {
        if (this.point < amount) {
            console.log(`포인트 부족: 지금 ${this.point}점`);
            return;
        }
        this.point -= amount;
    },
    getInfo() {
        return `${this.name} 회원: ${this.point}점`;
    }
};

// 아래 코드는 고치지 않는다.
member.addPoint(500);
member.addPoint(300);
console.log(member.getInfo());
member.usePoint(1000);
member.usePoint(600);
console.log(member.getInfo());
