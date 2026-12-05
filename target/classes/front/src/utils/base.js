export const apiBaseUrl = 'http://localhost:8080'
const base = {
  get() {
    return {
      url: apiBaseUrl + '/petshospital/',
      name: 'petshospital',
    }
  },
}
export default base