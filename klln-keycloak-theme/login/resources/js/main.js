// Site Themeing
let themeModeStore = "klln::store::themeMode";
if (window.localStorage.getItem(themeModeStore)) { 
    setTheme(window.localStorage.getItem(themeModeStore))
}
else{
    setTheme('default');
}

function setThemeLight() {
    document.getElementsByTagName('body')[0].classList.add('light-mode');
    document.getElementsByTagName('body')[0].classList.remove('dark-mode');
}
function setThemeDark() {
    document.getElementsByTagName('body')[0].classList.add('dark-mode');
    document.getElementsByTagName('body')[0].classList.remove('light-mode');
}

function checkTime(start, end) {
    var date = new Date(); // current time
    var hours = date.getHours();

    if (end > start) {
        if (hours >= start && hours < end) {
            return true
        } 
    } else {
        if (hours >= start || hours < end) {
            return true
        }
    }

    return false;
}

function setTheme(setThemeMode) {
    if (setThemeMode == 'dark') {
        setThemeDark();
        window.localStorage.setItem(themeModeStore, 'dark');
    }else if (setThemeMode == 'light'){
        setThemeLight();
        window.localStorage.setItem(themeModeStore, 'light');
    } else if (setThemeMode == 'default') {
        setTheme('light');
    } else{
        window.localStorage.setItem(themeModeStore, 'default');
        
        console.error('Cannot detect theme mode ==> ', setThemeMode);
    }
}


document.onclick = (e) => {
    let elAttributeTarget = e.target.getAttribute('data-klln-target');
    let toggleAttributeClass = e.target.getAttribute('data-klln-toggle-class');
    let addAttributeClass = e.target.getAttribute('data-klln-add-class');
    let removeAttributeClass = e.target.getAttribute('data-klln-remove-class');

    if (elAttributeTarget) {
        document.querySelectorAll(`${elAttributeTarget}`).forEach((e) => {
            if(toggleAttributeClass) e.classList.toggle(toggleAttributeClass || '');
            if(addAttributeClass) e.classList.add(addAttributeClass || '');
            if(removeAttributeClass) e.classList.remove(removeAttributeClass || '');
        })
    }


    let themeToggle = e.target.getAttribute('theme-toggle')

    if (themeToggle) {
        if (themeToggle == 'dark') {
            setTheme('dark')
        }else if (themeToggle == 'light') {
            setTheme('light')
        }else if (themeToggle == 'default') {
            setTheme('default')
        }else{
            if (document.getElementsByTagName('body')[0].classList.contains('light-mode')) {
                setTheme('dark')
            } else {
                setTheme('light')
            }
        }
    }
}


// Fixed Header
let setScrollingHeader = () => {
    document.querySelectorAll('.fixed-on-scroll').forEach((e)=>{
        if (window.scrollY > 20) {
            e.classList.add('scrolling-header')
        }else{
            e.classList.remove('scrolling-header')
        }
    })
}

window.onscroll = () => {
    setScrollingHeader();
};