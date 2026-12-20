# beldua_mobprog
Lab Activity 2
I followed the instructions and code to implement the posts, notifications, and enhancements. Some parts had red error highlights at first, but I debugged them until everything became okay and ran properly. It was also difficult because the computer was laggy and slow to run and display the output, though I was still able to finish by fixing the errors and waiting for the changes to load.

Lab Activity 3: discussion

I integrated reusable layout widgets into the news feed, notifications, and profile screens. The `PostCard` is reused for both the news feed and profile wall, while `CustomInfo` handles notification entries and `CustomButton` provides consistent follow and message actions.

The challenges included supporting both asset and network images, preventing layout overflow in the profile header, and displaying a fallback when an image value is missing or invalid. I addressed these by checking whether image values are empty, using asset/network image fallbacks, and organizing the profile content with tabs and a `GridView`.

Lab Activity 4: discussion

I added a reusable detail screen and connected both feed posts and notifications to it. The notification avatar now displays an available image and falls back to a person icon when no image is provided. The like count on the detail screen increases whenever the Like button is pressed.

The main challenge was passing the selected post's content, images, author, date, and current like count to the detail screen consistently from both entry points. I handled this by using the same `DetailScreen` for post cards and notification items, while keeping the like count in the detail screen's state.
