<script setup>
/**
 * @description swiper 3D翻转效果
 *
 * banners 轮播图列表
 * item.pictrue 图片
 *
 * bannerEvent 轮播图点击事件
 * showBanner 当前页面是否显示轮播图
 */
import { inject, onBeforeUnmount, onMounted, ref } from 'vue'
let { banners, bannerEvent, showBanner } = inject('header')
let mySwiper = null
let swiperRef = ref()
let paginationRef = ref()
let nextRef = ref()
let preRef = ref()

onMounted(() => {
  mySwiper = new Swiper(swiperRef.value, {
    autoplay: true, //启动自动切换
    speed: 1800, //切换速度
    loop: false, //开启循环
    grabCursor: true,
    effect: 'creative',
    creativeEffect: {
      prev: {
        shadow: true,
        translate: ['-120%', 0, -500],
      },
      next: {
        shadow: true,
        translate: ['120%', 0, -500],
      },
    },
    //navigation: {
      //nextEl: nextRef.value, //设置前进按钮
      //prevEl: preRef.value, //设置后退按钮
    //},
    pagination: {
      el: paginationRef.value,
      clickable: true,
    },
    observer: true,
    observeParents: true,
  })
})

onBeforeUnmount(() => {
  mySwiper && mySwiper.destroy()
  mySwiper = null
})
</script>

<template>
  <div v-if="showBanner" class="banner-wrapper">
    <div class="swiper mySwiper" ref="swiperRef">
      <div class="swiper-wrapper">
        <div class="swiper-slide" v-for="item in banners" :key="item.id"><img :src="item.picture" @click="bannerEvent(item)" draggable="false" /></div>
      </div>
      <div class="swiper-button-next" ref="nextRef"></div>
      <div class="swiper-button-prev" ref="preRef"></div>
      <div class="swiper-pagination" ref="paginationRef"></div>
    </div>
  </div>
</template>

<style>
.banner-wrapper {
  .swiper {
    max-width: 80%;
    height: 480px;
    position: relative;
    margin: 30px auto 40px;
  }
  .swiper-slide {
    background-position: center;
    background-size: cover;
  }
  .swiper-slide img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  /*先去掉默认箭头样式*/
  .swiper-button-prev:after {
    display: none;
  }
  .swiper-button-next:after {
    display: none;
  }
  /*再自定义箭头样式*/
  .swiper-button-prev {
    width: 35px;
    height: 35px;
    background: url() no-repeat;
    bottom: 15px;
  }
  .swiper-button-next {
    width: 35px;
    height: 35px;
    background: url() no-repeat;
    bottom: 15px;
  }

  /*自定义分页器样式*/
  .swiper-pagination span {
    width: 12px;
    height: 12px;
    background: var(--btn-bg-color-);
  }
}
</style>

