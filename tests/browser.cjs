const {chromium}=require("playwright");
const assert=require("node:assert/strict");
(async()=>{
 const browser=await chromium.launch({headless:true});
 try {
  const page=await browser.newPage();
  await page.goto("http://127.0.0.1:8080/");
  await page.getByRole("heading",{name:"Omega Proxy Studio"}).waitFor();
  await page.waitForFunction(()=>document.querySelector("#gateway").textContent.trim()==="ok");
  await page.locator("#host").fill("bad;include /etc/passwd");
  await page.locator("#generate").click();
  assert.match(await page.locator("#preview").textContent(),/Invalid/);
  await page.locator("#host").fill("backend-a");
  await page.locator("#generate").click();
  assert.match(await page.locator("#preview").textContent(),/backend-a:8080/);
  const violations=await page.evaluate(()=>[...document.querySelectorAll("input")].filter(e=>!e.labels.length).length);
  assert.equal(violations,0);
  await page.keyboard.press("Tab");
  console.log("Browser checks passed; limited accessibility checks, not WCAG certification");
 } finally {await browser.close();}
})().catch(err=>{console.error(err);process.exit(1);});
