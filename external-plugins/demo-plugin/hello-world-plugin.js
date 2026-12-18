/**
 * Minimal OpenSCD plug-in.
 */
export default class HelloWorldPlugin extends HTMLElement {
  constructor() {
    super();
    this.show('World');
  }

  show(name) {
    const heading = document.createElement('h1');
    heading.textContent = `Hello ${name}!`;
    this.replaceChildren(heading);
  }
}
