function setupPriceCalculation() {
  const priceInput = document.getElementById("item-price");

  if (priceInput === null) {
    return;
  }

  const feeElement = document.getElementById("add-tax-price");
  const profitElement = document.getElementById("profit");

  priceInput.oninput = () => {
    const price = Number(priceInput.value);
    const fee = Math.floor(price * 0.1);
    const profit = price - fee;
    feeElement.textContent = fee;
    profitElement.textContent = profit;
  };
}

document.addEventListener("turbo:load", setupPriceCalculation);
document.addEventListener("turbo:render", setupPriceCalculation);



