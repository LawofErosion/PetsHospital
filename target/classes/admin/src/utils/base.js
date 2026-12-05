export const apiBaseUrl = 'http://localhost:8080'
const base = {
  get() {
    return {
      url: apiBaseUrl + '/petshospital/',
      name: 'petshospital',
      frontUrl: 'http://localhost:8080/petshospital/front/dist/index.html',
    }
  },
}
export default base