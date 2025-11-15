window.addEventListener('DOMContentLoaded', =>
  radios = document.querySelectorAll("[data-js='variant-radio']")
  thumbnailsLinks = document.querySelectorAll("[data-js='product-thumbnail'] a, [data-js='variant-thumbnail'] a")
  productImage = document.querySelector("[data-js='product-main-image']")
  variantsThumbnails = document.querySelectorAll("[data-js='variant-thumbnail']")

  if (radios.length > 0)
    SELECTED_RADIO = document.querySelector("[data-js='variant-radio'][checked='checked']")
    updateVariantPrice(SELECTED_RADIO)
    updateVariantImages(SELECTED_RADIO.value)

  radios.forEach(radio =>
    radio.addEventListener('click', =>
      updateVariantPrice(radio)
      updateVariantImages(radio.value)
    )
  )

  thumbnailsLinks.forEach(thumbnailLink =>
    thumbnailLink.addEventListener('click', (event) =>
      event.preventDefault()
      updateProductImage(thumbnailLink.href)
    )
  )

  updateVariantPrice = (variant) ->
    VARIANT_PRICE = variant.dataset.jsPrice
    if (VARIANT_PRICE)
      document.querySelector("[data-js='price']").innerHTML = VARIANT_PRICE


  updateVariantImages = (variantId) ->
    selector = "[data-js='variant-thumbnail'][data-js-id='" + variantId + "']"
    variantsThumbnailsToDisplay = document.querySelectorAll(selector)

    variantsThumbnails.forEach(thumbnail =>
      thumbnail.style.display = 'none'
    )

    variantsThumbnailsToDisplay.forEach(thumbnail =>
      thumbnail.style.display = 'list-item'
    )

    if(variantsThumbnailsToDisplay.length)
      variantFirstImage = variantsThumbnailsToDisplay[0].querySelector('a').href
      updateProductImage(variantFirstImage)

  updateProductImage = (imageSrc) ->
    productImage.src = imageSrc
)
