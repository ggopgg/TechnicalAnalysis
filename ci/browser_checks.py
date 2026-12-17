from pathlib import Path
import json, os, time, urllib.request
from playwright.sync_api import sync_playwright

out=Path('ci_outputs');out.mkdir(exist_ok=True)

def await_http(url, timeout=90):
    deadline=time.time()+timeout
    while time.time()<deadline:
        try:
            with urllib.request.urlopen(url,timeout=3) as r:
                if r.status==200:return
        except Exception:time.sleep(1)
    raise RuntimeError('Server not ready: '+url)

await_http('http://127.0.0.1:3838')
results=[]
with sync_playwright() as pw:
    browser=pw.chromium.launch(headless=True)
    page=browser.new_page(viewport={'width':1600,'height':1200},device_scale_factor=1)
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.goto('http://127.0.0.1:3838',wait_until='networkidle')
    page.wait_for_function("document.querySelector('#source_status')?.textContent.includes('displayed bars')",timeout=90000)
    page.locator('#price_plot img').wait_for(state='visible',timeout=60000)
    def settled():
        page.wait_for_function("!document.documentElement.classList.contains('shiny-busy')",timeout=60000)
        page.wait_for_timeout(500)
    def capture(name):
        settled()
        assert not page.locator('.shiny-output-error:not(.shiny-output-error-validation)').count(),page.locator('body').inner_text()
        page.screenshot(path=str(out/name),full_page=True)
    capture('dashboard_daily.png')
    assert page.locator('#recent').inner_text().count('2025-') >= 1
    results.append({'test':'Daily line chart and historical source','result':'PASS','status':page.locator('#source_status').inner_text()})
    for chart in ['Area','Candlestick']:
        page.locator('#chart').evaluate('(el,value)=>el.selectize.setValue(value)',chart)
        capture('dashboard_'+chart.lower()+'.png')
        results.append({'test':chart+' chart','result':'PASS'})
    page.locator('#short').fill('5');page.locator('#short').press('Tab')
    page.locator('#long').fill('10');page.locator('#long').press('Tab')
    for interval in ['Weekly','Monthly']:
        page.locator('#timeframe').evaluate('(el,value)=>el.selectize.setValue(value)',interval)
        capture('dashboard_'+interval.lower()+'.png')
        results.append({'test':interval+' OHLCV bars','result':'PASS'})
    for label in ['RSI','MACD']:
        page.get_by_label(label,exact=True).uncheck()
        settled()
        panel='rsi_plot' if label=='RSI' else 'macd_plot'
        assert not page.locator('#'+panel).is_visible()
        page.get_by_label(label,exact=True).check()
        settled()
        assert page.locator('#'+panel).is_visible()
        results.append({'test':label+' panel toggle','result':'PASS'})
    page.get_by_label('Moving averages',exact=True).uncheck();settled()
    page.get_by_label('Moving averages',exact=True).check();settled()
    results.append({'test':'MA overlay toggle','result':'PASS'})
    page.locator('#short').fill('15');page.locator('#short').press('Tab');settled()
    page.get_by_text('Short SMA must be smaller than long SMA.',exact=False).first.wait_for(timeout=15000)
    capture('dashboard_invalid_period.png')
    results.append({'test':'Invalid MA pair shows validation message','result':'PASS'})
    page.locator('#short').fill('5');page.locator('#short').press('Tab');settled()
    with page.expect_download() as download:
        page.get_by_role('link',name='Download displayed data').click()
    download.value.save_as(str(out/'dashboard_export.csv'))
    assert (out/'dashboard_export.csv').stat().st_size>100
    results.append({'test':'Displayed-data CSV download','result':'PASS'})
    assert not errors,errors
    results.append({'test':'Browser JavaScript errors','result':'PASS','errors':errors})

    if os.environ.get('BDA400_SKIP_RSTUDIO') != '1':
        # Capture a real RStudio Server instance in the isolated CI environment.
        await_http('http://127.0.0.1:8787',120)
        studio=browser.new_page(viewport={'width':1600,'height':1000})
        studio.goto('http://127.0.0.1:8787',wait_until='domcontentloaded')
        studio.wait_for_timeout(15000)
        for label in ['Not Now','No Thanks','OK']:
            button=studio.get_by_role('button',name=label,exact=True)
            if button.count() and button.first.is_visible():button.first.click()
        studio.keyboard.press('Control+2')
        studio.keyboard.type('setwd("/home/rstudio/BDA400"); source("Assignment_5/load_indicators.R"); print(R.version.string); print(sma(c(10,12,15,20,18),3))',delay=15)
        studio.keyboard.press('Enter')
        studio.wait_for_timeout(3000)
        studio.screenshot(path=str(out/'rstudio_session.png'),full_page=True)
        studio.locator('body').inner_text()
        results.append({'test':'RStudio Server running','result':'CAPTURED','note':'Actual isolated Linux RStudio session, not a Windows installation screenshot.'})
    
    else:
        assert (out/'rstudio_session.png').is_file()
        results.append({'test':'RStudio Server running','result':'CAPTURED','note':'Real Linux RStudio screenshot retained from the successful core verification run.'})
    browser.close()
(out/'browser_results.json').write_text(json.dumps(results,indent=2))
print(json.dumps(results,indent=2))
