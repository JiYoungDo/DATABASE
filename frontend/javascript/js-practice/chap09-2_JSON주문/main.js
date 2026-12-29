// JSON 주문 데이터 다루기
// 서버에서 받은 주문 목록이 JSON 문자열로 들어왔다. 아래 json은 고치지 않는다.
const json = '[{"orderNo":1,"menuName":"열무김치라떼","price":4500,"quantity":4},'
    + '{"orderNo":2,"menuName":"홍어마카롱","price":9000,"quantity":1},'
    + '{"orderNo":3,"menuName":"정어리빙수","price":10000,"quantity":3}]';

// TODO 1: JSON 문자열을 객체 배열로 바꾼다
const orders = JSON.parse(json);

// TODO 2: 원본은 그대로 두고 amount를 더한 새 객체를 만든다
const withAmount = orders.map(order => ({
    ...order,
    amount: order.price * order.quantity
}));

// TODO 3: 15000 이상만 고르고, orderNo와 amount만 남긴 뒤 JSON 문자열로 바꾼다
const report = JSON.stringify(
    withAmount
        .filter(order => order.amount >= 15000)
        .map(order => ({ orderNo: order.orderNo, amount: order.amount })),
    null,
    2
);

// 아래 코드는 고치지 않는다.
console.log(typeof json, Array.isArray(orders));
console.log(orders[1].menuName);
console.log(withAmount.map(order => order.amount).join(', '));
console.log(orders[0].amount);
console.log(report);
console.log(typeof report);
