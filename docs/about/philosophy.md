---
description: "Explore the five principles behind Lesli Framework and how they guide modular architecture, reusable components and developer experience in Ruby on Rails."
---

# The Lesli Philosophy

An invoicing application and a support desk have different rules. Both need
permissions, navigation, forms and a way to find records. Each team has to
decide how these pieces fit together and how people will use them.

Lesli is a modular Ruby on Rails framework for business applications. It brings
recurring decisions into shared code so developers can spend more time on the
rules specific to their work. Five principles guide what Lesli provides and
what stays in the application.

## Ready by Default

The simplest supported way to use a feature should also be the recommended
one. Once you have installed LesliView and loaded the shared assets, a primary
submit button takes one line of ERB.

```erb
<%= render LesliView::Elements::Button.new("Save", type: :submit) %>
```

The form determines what gets saved. The button already has a primary style,
a visible keyboard focus state and a touch target that adapts to the device.
You can use it without assembling a set of CSS classes for every form.

The same principle applies to Engines. You choose which ones to install.
Each should offer a useful starting point once its documented requirements
are met.

## Convention over Configuration

Ruby on Rails makes unfamiliar code easier to navigate by giving familiar
things predictable names and locations. Lesli carries that expectation across
Engine boundaries.

For example, LesliBabel declares the `labels` resource in `config/routes.rb`
and handles its requests in `LesliBabel::LabelsController`. When you move to
LesliShield, you can follow the same path from the `roles` resource to
`LesliShield::RolesController`. Each Engine chooses which actions to expose.

An option earns its place when an application needs to make a real decision.
Otherwise, a convention gives every new contributor one less setting to learn.

## Consistency by Design

In LesliBabel, a translator selects a module to browse its labels. In
LesliShield, an administrator selects a group of permissions to review a role.
Both screens use `LesliView::Layout::NavigationSidebar`.

The Engines supply different destinations and labels. The shared component
keeps those choices beside the content on desktop and lets people expand
them on a narrow screen. Someone who knows one screen can navigate the other.
A keyboard navigation fix can benefit both.

## Semantic Customization

Two buttons can submit the same kind of form and have very different
consequences. A form that deletes a record can express that intent directly.

```erb
<%= render LesliView::Elements::Button.new("Delete", type: :submit, danger: true) %>
```

The label tells the user what will happen. The `danger` option communicates
the risk to the component. The application still controls authorization and
deletion. LesliView can improve the contrast of destructive actions without
changing the code that describes them.

Standard fields follow the same rule. A validation error changes what a
person needs to know. Choosing a different border style for every form adds
a decision without helping them complete it.

## Centralized Theming

Lesli Core integrates Engines into the host application. LesliAssets provides
the shared theme, fonts and icons. LesliView uses these foundations to give
components consistent spacing, proportions and interaction states.

For example, a host can supply its brand color through
`--lesli-theme-color-primary`. LesliAssets uses it to resolve the primary
color and derive related shades. A team can adjust that value in one place
and review the result on buttons and navigation across the application.

Engines retain their collection colors, icons and brand assets. These cues
help people recognize where they are while familiar controls keep working
the same way.

## Building Software with Lesli

When a new requirement appears, ask which part belongs to the business and
which part another application could reuse. Keeping that boundary clear makes
everyday changes more predictable and maintenance easier. It also leaves room
for the flexibility that makes working with Rails enjoyable.

> Developers define what the application does.
> Lesli defines how it looks and feels.

Start with [Getting Started](/engines/lesli/start/installation/), then explore
the [Architecture](/engines/lesli/about/architecture/) and
[Ecosystem](/engines/lesli/about/ecosystem/). For interface work, see
[LesliView](/gems/view/) and [LesliAssets](/gems/assets/). To propose a shared
change, read [Contributing](/engines/lesli/contributing/github/).
