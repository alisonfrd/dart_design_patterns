abstract class Payment {
  void pay(double amount);
}

class PixPayment implements Payment {
  @override
  void pay(double amount) {
    print('Pagando $amount via PIX');
  }
}

class CreditCardPayment implements Payment {
  @override
  void pay(double amount) {
    print('Pagando $amount via Credit Card');
  }
}

/// Se não fosse utilizar factory
// final payment = CreditCardPayment(); //Totalmente acoplado
// payment.pay(100);

/// Com Factory Payment

enum PaymentType { pix, creditCard }

class PaymentFactory {
  static Payment create(PaymentType type) {
    switch (type) {
      case PaymentType.pix:
        return PixPayment();
      case PaymentType.creditCard:
        return CreditCardPayment();
    }
  }
}

void main() {
  final payment = PaymentFactory.create(PaymentType.pix);
  payment.pay(100.0); //Você não sabe se é Pix ou Cartão, só usa o Payment
}
