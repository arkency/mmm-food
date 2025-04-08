# Mmm Food

Rails 8 app with(out) Hotwire and TailwindCSS, used for the  ***From Static to Reactive workshop***.

## SUPER IMPORTANT

Install **all** the dependencies before the workshop - it'll save you a lot of time! (`./bin/setup`) 

Highly recommend adding [hotwire-dev-tools](https://github.com/leonvogt/hotwire-dev-tools) to your browser.




## Development

```bash
./bin/dev
```

## Brief

During the workshop we'll transform a static food ordering Rails app into a reactive one using all parts of Hotwire. Make sure (again!) to check out this repo before the workshop starts and install all the dependencies. 

## Quests

### `00` Check the network tab

Open the network tab in your browser's dev tools and check the requests being made when you **hover** over various elements on the page.

### `01` Fix the broken link

The trash icon is not working correctly. It shouldn't clear the entire cart when hovered over. Fix it so that it only clears it when clicked.

<details>
<summary>💡 Hint</summary>

Check out the `data-turbo="false"`.
</details>

### `02` Let's use first frame

like button

content missing


### turbo confirm -> deleting dish

frame your order sidebar


<%= turbo_refreshes_with method: :morph, scroll: :preserve  %>

wrap your orders table in a turbo frame (with pagination!)




### `06` Let's talk about morph vs stream

### `07` Improve the adding to basket experience

### `08` Autosubmit search form

### `04` Modal support

### `05` Live basket

### `09` Add a loading spinner

### `10` Live update order status

### `11` Live update the chart 

### Prevent jumping to the top orders table

### Stream new orders to the table

### Folding / unfolding orders kanban

### live removing out for delivery orders

### view transition for checkout 



### likes 