const pay = () => {
  const form = document.getElementById("charge-form");
  if (!form || form.dataset.payInitialized) return;
  form.dataset.payInitialized = "true";

  const publicKey = gon.public_key
  const payjp = Payjp(publicKey) // PAY.JPテスト公開鍵
  const elements = payjp.elements();
  const numberElement = elements.create('cardNumber');
  const expiryElement = elements.create('cardExpiry');
  const cvcElement = elements.create('cardCvc');

  numberElement.mount('#number-form');
  expiryElement.mount('#expiry-form');
  cvcElement.mount('#cvc-form');

  let submitting = false;

  form.addEventListener("submit", (e) => {
    e.preventDefault();

    if (submitting) return;
    submitting = true;

    form.querySelectorAll('input[name="token"]').forEach(input => input.remove());

    payjp.createToken(numberElement).then(function (response) {
      if (!response.error) {
        const token = response.id;
        const tokenObj = `<input value="${token}" name="token" type="hidden">`;
        form.insertAdjacentHTML("beforeend", tokenObj);
      }

      numberElement.clear();
      expiryElement.clear();
      cvcElement.clear();
      form.submit();
    }).catch(() => {
      submitting = false;
      alert("決済情報の処理に失敗しました。");
    });
  });
};

window.addEventListener("turbo:load", pay);
window.addEventListener("turbo:render", pay);