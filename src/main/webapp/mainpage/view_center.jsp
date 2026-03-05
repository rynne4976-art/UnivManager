<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

	
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>논문 검색 메인</title>
</head>
<body>
<!-- 자동 캐러셀 -->
<section class="carousel" id="carousel">
  <div class="carousel-track" id="track">
    <div class="slide">
      <div class="title">슬라이드 1</div>
      <div class="desc">추천 논문 / 인기 키워드를 확인해보세요</div>
    </div>
    <div class="slide">
      <div class="title">슬라이드 2</div>
      <div class="desc">논문 검색을 더 빠르고 쉽게</div>
    </div>
    <div class="slide">
      <div class="title">슬라이드 3</div>
      <div class="desc">자료실과 커뮤니티까지 한 번에</div>
    </div>
  </div>

  <button class="carousel-btn prev" type="button" aria-label="이전 슬라이드">‹</button>
  <button class="carousel-btn next" type="button" aria-label="다음 슬라이드">›</button>

  <div class="dots" id="dots" aria-label="슬라이드 선택"></div>
</section>

<section class="main">
  <!-- 게시판 -->
  <div class="box board">
    <h3>게시판</h3>
    <p>공지사항 / 최신글</p>
  </div>

  <!-- 논문 서칭 -->
  <div class="box search-section">
    <h2>논문서칭</h2>
    <div class="search-box">
      <input type="text" placeholder="검색어 입력" />
      <button>검색</button>
    </div>
  </div>

  <!-- 오른쪽 -->
  <div class="side">
    <div class="box">
      <h3>🚌 버스 시간표</h3>
      <ul class="time-list">
        <li><span>08:00</span><span>학교행</span></li>
        <li><span>09:30</span><span>학교행</span></li>
        <li><span>11:00</span><span>학교행</span></li>
        <li><span>13:00</span><span>학교행</span></li>
        <li><span>15:30</span><span>학교행</span></li>
      </ul>
    </div>

    <div class="box">
      <h3>📅 주간 일정</h3>
      <ul class="time-list">
        <li><span>09:00</span><span>강의</span></li>
        <li><span>11:00</span><span>세미나</span></li>
        <li><span>14:00</span><span>연구미팅</span></li>
        <li><span>16:00</span><span>과제 제출</span></li>
      </ul>
    </div>
  </div>
</section>

<script>
(function(){
	  var carousel = document.getElementById("carousel");
	  if(!carousel) return;

	  var track = document.getElementById("track");
	  if(!track) return;

	  var slides = Array.prototype.slice.call(track.children);
	  var prevBtn = carousel.querySelector(".prev");
	  var nextBtn = carousel.querySelector(".next");
	  var dotsWrap = document.getElementById("dots");

	  var index = 0;
	  var intervalMs = 3500;
	  var timer = null;

	  // dots 생성
	  if(dotsWrap){
	    for(var i=0;i<slides.length;i++){
	      (function(i){
	        var b = document.createElement("button");
	        b.type = "button";
	        b.className = "dot" + (i === 0 ? " active" : "");
	        b.setAttribute("aria-label", (i + 1) + "번 슬라이드");
	        b.onclick = function(){ goTo(i, true); };
	        dotsWrap.appendChild(b);
	      })(i);
	    }
	  }

	  function getDots(){
	    if(!dotsWrap) return [];
	    return Array.prototype.slice.call(dotsWrap.children);
	  }

	  function update(){
	    track.style.transform = "translateX(-" + (index * 100) + "%)";
	    var dots = getDots();
	    for(var i=0;i<dots.length;i++){
	      if(i === index) dots[i].classList.add("active");
	      else dots[i].classList.remove("active");
	    }
	  }

	  function goTo(i, userAction){
	    if(typeof userAction === "undefined") userAction = false;
	    index = (i + slides.length) % slides.length;
	    update();
	    if(userAction) restart();
	  }

	  function next(userAction){
	    if(typeof userAction === "undefined") userAction = false;
	    goTo(index + 1, userAction);
	  }

	  function prev(userAction){
	    if(typeof userAction === "undefined") userAction = false;
	    goTo(index - 1, userAction);
	  }

	  function start(){
	    stop();
	    timer = setInterval(function(){ next(false); }, intervalMs);
	  }

	  function stop(){
	    if(timer) clearInterval(timer);
	    timer = null;
	  }

	  function restart(){
	    start();
	  }

	  if(nextBtn) nextBtn.onclick = function(){ next(true); };
	  if(prevBtn) prevBtn.onclick = function(){ prev(true); };

	  carousel.onmouseenter = stop;
	  carousel.onmouseleave = start;

	  carousel.onkeydown = function(e){
	    e = e || window.event;
	    var key = e.key || e.keyCode;
	    if(key === "ArrowRight" || key === 39) next(true);
	    if(key === "ArrowLeft"  || key === 37) prev(true);
	  };
	  carousel.tabIndex = 0;

	  update();
	  start();
	})();
</script>
</body>
</html>