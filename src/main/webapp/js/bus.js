
const SERVICE_KEY = "b48401cf98b243db75c7cef7d1948f3b684ace34b5adddefb9e5bd1c65665482";
const BASE_URL =
"https://api.odcloud.kr/api/3079310/v1/uddi:4eccd3ef-d4ab-4706-bbb9-dad3edd62833_201905271750";

let generatedSchedule = [];

/* ================= 데이터 로드 보완 ================= */
async function loadBusData(){
    try {
        const url = `${BASE_URL}?page=1&perPage=100&serviceKey=${SERVICE_KEY}`;
        const res = await fetch(url);
        
        // HTTP 응답 상태 확인
        if(!res.ok) throw new Error("데이터를 가져오지 못했습니다.");
        
        const json = await res.json();
        
        // 데이터 존재 여부 확인
        if (json.data) {
            generateSchedule(json.data);
            renderBusList();
        }
    } catch (error) {
        console.error("Error:", error);
        document.getElementById("busList").innerHTML = "데이터 로딩 중 오류가 발생했습니다.";
    }
}

/* ================= 시간표 생성 ================= */

function generateSchedule(data){

    generatedSchedule = [];

    data.forEach(r=>{

        if(!r.첫차 || !r.막차 || !r.배차간격) return;

        let first = Math.max(timeToMin(r.첫차), timeToMin("08:00"));
        let last = Math.min(timeToMin(r.막차), timeToMin("20:00"));
        let interval = parseInt(r.배차간격);

        if(isNaN(interval)) return;

        for(let t=first; t<=last; t+=interval){
            if(t%10!==0) continue;

            generatedSchedule.push({
                timeStr:minToTime(t),
                timeMin:t,
                route:r.노선번호,
                start:r.기점,
                end:r.종점
            });
        }
    });

    generatedSchedule.sort((a,b)=>a.timeMin-b.timeMin);
}

/* ================= 렌더링 ================= */

function renderBusList(){

    const grouped = {};

    generatedSchedule.forEach(b=>{
        if(!grouped[b.timeStr]) grouped[b.timeStr]=[];
        if(!grouped[b.timeStr].includes(b.route))
            grouped[b.timeStr].push(b.route);
    });

    const times = Object.keys(grouped);

    let html = `
        <div class="bus-header">
            <div>시간</div>
            <div>노선</div>
            <div>시간</div>
            <div>노선</div>
        </div>
    `;

    for(let i=0;i<times.length;i+=2){

        let left = times[i];
        let right = times[i+1];

        html += `
        <div class="bus-row">
            <div class="time">${left||""}</div>
            <div class="routes">${makePills(grouped[left])}</div>
            <div class="time">${right||""}</div>
            <div class="routes">${makePills(grouped[right])}</div>
        </div>
        `;
    }

    document.getElementById("busList").innerHTML = html;
}

function makePills(routes){
    if(!routes) return "";
    return routes.slice(0,3)
        .map(r=>`<span class="bus-pill">${r}</span>`)
        .join("");
}

/* ================= 추천 기능 ================= */

function recommendBus(){

    const input = document.getElementById("endTime").value;
    const result = document.getElementById("recommendResult");

    if(!input){
        result.innerHTML="<div class='no-bus'>시간을 선택하세요</div>";
        return;
    }

    const inputMin = timeToMin(input);

    // 🔥 10분 여유 적용
    const buffer = 10;
    const adjustedTime = inputMin + buffer;

    const next = generatedSchedule.find(b=>b.timeMin >= adjustedTime);

    if(!next){
        result.innerHTML="<div class='no-bus'>운행 종료 시간 이후입니다</div>";
        return;
    }

    const sameTime = generatedSchedule
        .filter(b=>b.timeStr===next.timeStr)
        .slice(0,3);

    result.innerHTML=`
        <div class="recommend-box">
        🕒 <strong>${next.timeStr}</strong><br><br>
        ${sameTime.map(b=>
            `🚌 ${b.route} (${b.start} → ${b.end})`
        ).join("<br>")}
        </div>
    `;
}

/* ================= 시간 변환 함수 안정성 ================= */
function timeToMin(t){
    if(!t || typeof t !== 'string') return 0; // null이나 형식이 잘못된 경우 방어
    let [h, m] = t.split(":").map(Number);
    return (h || 0) * 60 + (m || 0);
}

function minToTime(m){
    let h=Math.floor(m/60);
    let mm=m%60;
    return String(h).padStart(2,'0')+":"+String(mm).padStart(2,'0');
}

loadBusData();
