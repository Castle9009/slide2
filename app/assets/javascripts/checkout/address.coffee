window.addEventListener('DOMContentLoaded', =>
  if (document.getElementById('checkout_form_address'))
    #  Hidden by default to support browsers with javascript disabled
    document.querySelectorAll('.js-address-fields').forEach(field => field.style.display = 'block')

    statesCache = {}

    updateState = (stateContainer, countryId) ->
      if (statesCache[countryId])
        fillStates(stateContainer, countryId)
        return

      fetch(`${Solidus.routes.states_search}?country_id=${countryId}`)
        .then(response => response.json())
        .then(data =>
          statesCache[countryId] =
            states: data.states,
            states_required: data.states_required
          fillStates(stateContainer, countryId)
        )

    fillStates = (stateContainer, countryId) ->
      stateData = statesCache[countryId]

      if (!stateData)
        return

      statesRequired = stateData.states_required
      states = stateData.states

      stateSelect = stateContainer.querySelector('select')
      stateInput = stateContainer.querySelector('input')

      if (states.length > 0)
        selected = parseInt(stateSelect.value)
        stateSelect.innerHTML = ''
        statesWithBlank = [{ name: '', id: ''}].concat(states)
        statesWithBlank.forEach(state =>
          selectOption = document.createElement('option')
          selectOption.value = state.id
          selectOption.innerHTML = state.name
          if (selected === state.id)
            selectOption.setAttribute('selected', true)
          stateSelect.appendChild(selectOption)
        )
        stateSelect.style.display = 'block'
        stateSelect.removeAttribute('disabled')
        stateInput.style.display = 'none'
        stateInput.setAttribute('disabled', true)
        stateContainer.style.display = 'block'
        if (statesRequired)
          stateSelect.classList.add('required')
          stateContainer.classList.add('field-required')
        else
          stateSelect.classList.remove('required')
          stateContainer.classList.remove('field-required')
        
        stateInput.classList.remove('required')
      else
        stateSelect.style.display = 'none'
        stateSelect.setAttribute('disabled', true)
        stateInput.style.display = 'block'
        if (statesRequired)
          stateContainer.classList.add('field-required')
          stateInput.classList.add('required')
        else
          stateInput.value = ''
          stateContainer.classList.remove('field-required')
          stateInput.classList.remove('required')

        stateContainer.style.display = !!statesRequired ? 'block' : 'none'
        if (!statesRequired)
          stateInput.setAttribute('disabled', true)
        else
          stateInput.removeAttribute('disabled')
          stateSelect.classList.remove('required')

    document.querySelectorAll('.js-trigger-state-change').forEach(element =>
      element.addEventListener('change', =>
        stateContainer = document.querySelector(element.dataset.stateContainer)
        if (stateContainer)
          countryId = element.value
          updateState(stateContainer, countryId)
      )
    )

    document.querySelectorAll('.js-trigger-state-change:not([hidden])').forEach(element =>
      element.dispatchEvent(new Event('change'))
    )

    orderUseBilling = document.getElementById 'order_use_billing'
    orderUseBilling.addEventListener 'change', ->
      update_shipping_form_state(orderUseBilling)

    update_shipping_form_state= (order_use_billing) ->
      addressInputs = document.querySelectorAll('#shipping .address-inputs')
      inputs = document.querySelectorAll('#shipping .address-inputs input')
      selects = document.querySelectorAll('#shipping .address-inputs select')
      if (order_use_billing.checked)
        addressInputs.forEach(addressInput => addressInput.style.display = 'none')
        inputs.forEach(input => input.setAttribute('disabled', true))
        selects.forEach(sel => sel.setAttribute('disabled', true))
      else
        addressInputs.forEach(addressInput => addressInput.style.display = 'block')
        inputs.forEach(input => input.removeAttribute('disabled'))
        selects.forEach(sel => sel.removeAttribute('disabled'))
        document.querySelector('#shipping .js-trigger-state-change').dispatchEvent(new Event('change'))

    update_shipping_form_state(orderUseBilling)
)
