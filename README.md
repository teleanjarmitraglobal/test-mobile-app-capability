# Mobile App Capability Test

## Objective

Create a small mobile application to demonstrate your ability to design and implement application state, UI flows, and interaction patterns similar in complexity to a production-style mobile app.

Flutter is strongly recommended, but you may use another language or framework if you are more comfortable with it.

The app theme or business context is fully up to you. It does not need to match our company domain. What we want to evaluate is how you structure the app, manage state, and handle user interactions.

## Main Focus

Your submission should clearly demonstrate these capabilities:

- Login and authentication mechanism
- Multi-state page handling
- Dynamic dialogs

## Minimum Requirements

Please build an application that includes:

1. A login flow
   - The login form should feel realistic.
   - Authentication may be backed by a real API, a dummy API, or mocked/local logic.
   - Token/session handling, validation, loading states, and error states are a plus.

2. At least one page with multiple UI states
   - Example states: loading, empty, success, error, refreshing, unauthorized.
   - The state transitions should be clear and well handled.

3. Dynamic dialogs
   - Dialog content should change based on state, selected item, action, or API result.
   - Examples: confirmation dialog, validation dialog, success/failure dialog, item detail dialog.

4. Form handling
   - Include at least one meaningful form besides login, or make the login form sufficiently complete.
   - Validation, disabled/loading states, and error messages are recommended.

## Data Source Options

You may choose any of the following:

- Use public APIs from the internet
- Create your own dummy API
- Mock the data locally inside the app
- Use our public products endpoint:
  [`https://core-sandbox.teleanjarmitraglobal.co.id/api/v1/products`](https://core-sandbox.teleanjarmitraglobal.co.id/api/v1/products)

The products endpoint can be consumed without token or special headers.

If you build a dummy API, that is a plus.

## Recommended Scope

Keep the project focused and practical. We are not looking for a huge app. A small but well-structured app is better than a large unfinished one.

Example ideas:

- Shop or catalog app
- Booking app
- Task or productivity app
- Event app
- Finance tracker
- Any other concept you prefer

## What We Will Evaluate

We will mainly look at:

- App structure and code organization
- State management approach
- Quality of the login/authentication flow
- Quality of form handling
- Handling of multiple UI states
- Dynamic dialog behavior
- Overall UI/UX clarity
- Error handling and edge cases
- Cleanliness and completeness of the project setup

## Submission Instructions

Please submit your work in a branch named:

`developers/<your-name>`

Example:

`developers/irvan-hilmi`

## Required Documentation

Your submission must include a `README.md` that explains:

- What stack/framework you used
- How to run the application
- Any environment/setup requirements
- How authentication works in your implementation
- What API/data source you used
- How to run the dummy API, if you created one

## Notes

- Flutter is recommended, but other technologies are allowed.
- You are free to define the page context and design direction.
- You may keep authentication fully mocked if needed, as long as the flow is implemented clearly.
- Extra points for a dummy backend, better UX, and thoughtful state handling.

## Goal

The main goal of this test is not domain knowledge. It is to understand how you design, build, and handle a mobile app flow involving:

- authentication
- forms
- multiple states
- dialogs
- API or mocked data integration
