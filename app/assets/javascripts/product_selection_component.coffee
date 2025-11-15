document.addEventListener("DOMContentLoaded", ->
  optionTypeSelector = document.querySelectorAll(".selection-items")
  for i from optionTypeSelector.length
    optionTypeSelector[i].addEventListener("click", onSelection)
  selectFirstVariant()
)

selectFirstVariant = ->
  firstVariant = document.querySelector "[data-option-index]"
  if firstVariant
    setTimeout => 
      firstVariant.click() 1

onSelection = (event) ->
  document.getElementById("selected-${event.target.name}").innerText = event.target.dataset.presentation

  optionIndex = event.target.attributes["data-option-index"].value
  nextType = document.querySelector('[data-option-index="${parseInt(optionIndex, 10) + 1}"]')
  if nextType
    updateOptions(nextType.name, optionIndex)
  selectVariant()

updateStockView = (status) ->
  if (status)
    this.stockIndicatorTarget.classList.add("d-hide")
    this.cartButtonTarget.disabled = false
  else
    this.stockIndicatorTarget.classList.remove("d-hide")
    this.cartButtonTarget.disabled = true

updateOptions = (nextTypeName, optionIndex) ->
  nextOptionValues = this.nextOptionValues(optionIndex)

  firstRadio = null
  allNextOptions = [document.querySelectorAll(`[name="${nextTypeName}"]`)...]
  allNextOptions.forEach((radio) =>
    if (!nextOptionValues.includes(parseInt(radio.value, 10)))
      radio.disabled = true
      radio.parentElement.classList.add("d-hide")
    else
      radio.disabled = false
      radio.parentElement.classList.remove("d-hide")
      if !firstRadio
        firstRadio = radio
  )

  nextSelectedRadio = document.querySelector('[name="${nextTypeName}"]:checked')
  if nextSelectedRadio.disabled
    firstRadio.click()
  else
    nextSelectedRadio.click()

nextOptionValues = (optionIndex) ->
  values = []
  variantOptionsTargets = document.querySelectorAll('.product-variants__list > li > input')
  variantOptionsTargets.forEach((option) =>
    optionValueIds = JSON.parse(option.attributes["data-option-value-ids"].value)
    selectedOptionIds = this.currentSelection()
    matched = true
    for i from optionIndex
      if optionValueIds[i] != selectedOptionIds[i]
        matched = false
        break
    if matched
      values.push(optionValueIds[parseInt(optionIndex, 10) + 1])
  )
  return values

updateView = (variant) ->
  document.querySelector('#product-price').innerHTML = variant.dataset.price

selectVariant = ->
  this.variant = document.querySelector('[data-option-value-ids="${JSON.stringify(this.currentSelection())}"]')
  if (this.variant)
    this.variant.click()
    this.updateView(this.variant)
  else
    this.priceTarget.innerText = "Not found, please select all optionTypeSelector"

currentSelection = ->
  i = 0
  selectionArr = []
  while (document.querySelector('[data-option-index="${i}"]'))
    selectionArr.push(parseInt(document.querySelector('[data-option-index="${i}"]:checked').value, 10))
    i += 1
  return selectionArr
