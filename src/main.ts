import './style.css'

const app = document.querySelector<HTMLDivElement>('#app')

if (app) {
  app.innerHTML = `
    <main style="font-family: Arial, sans-serif; max-width: 700px; margin: 80px auto; padding: 24px;">
      <h1>Projeto Social LegalJah</h1>
      <p>Conectando tecnologia e transformação social.</p>
      <h2>Status da API: <span id="api-status">verificando...</span></h2>
    </main>
  `

  const status = document.querySelector<HTMLSpanElement>('#api-status')

  fetch('/api/health')
    .then((response) => {
      if (!response.ok) throw new Error('Erro HTTP: ' + response.status)
      return response.json()
    })
    .then((data: { status: string }) => {
      if (status) status.textContent = data.status
    })
    .catch((error) => {
      console.error('Erro ao consultar a API:', error)
      if (status) status.textContent = 'indisponível'
    })
}
