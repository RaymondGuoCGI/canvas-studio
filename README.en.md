# Canvas Studio

Canvas Studio is a local infinite-canvas plugin for Codex. It brings a tldraw-powered canvas into Codex for visual thinking, annotation, image generation, and annotation-driven image edits. The canvas runs as a local web service, and its data is saved in the active user project under `canvas-studio/` instead of inside the plugin repository.

中文说明: [README.md](README.md)

## Features

- Open a local tldraw infinite canvas from Codex.
- Persist canvas pages and image assets in the active project directory.
- Create AI image holders on the canvas and ask Codex to generate images into the selected holder.
- Provide Canvas Studio annotation screenshots and let Codex generate clean revised images beside the original.
- Use Canvas Studio MCP tools to read selection state, insert images, and save page-local assets.

## Installation

### Ask Codex To Install It

Send the following message to Codex:

```text
Please install the Canvas Studio Codex plugin from https://github.com/RaymondGuoCGI/canvas-studio.git.
Clone the repository into ~/plugins/canvas-studio, verify that .codex-plugin/plugin.json exists,
add the plugin to the personal marketplace, then run codex plugin add canvas-studio@personal.
After installing, validate the plugin and tell me whether I should start a new conversation to load the new skills and MCP tools.
```

### Manual Install

Clone the plugin into the default location referenced by the Codex personal marketplace:

```bash
mkdir -p ~/plugins
git clone https://github.com/RaymondGuoCGI/canvas-studio.git ~/plugins/canvas-studio
cd ~/plugins/canvas-studio
npm install
npm run build
```

Make sure `~/.agents/plugins/marketplace.json` contains a Canvas Studio entry:

```json
{
  "name": "personal",
  "interface": {
    "displayName": "Personal"
  },
  "plugins": [
    {
      "name": "canvas-studio",
      "source": {
        "source": "local",
        "path": "./plugins/canvas-studio"
      },
      "policy": {
        "installation": "AVAILABLE",
        "authentication": "ON_INSTALL"
      },
      "category": "Productivity"
    }
  ]
}
```

Then install the plugin:

```bash
codex plugin add canvas-studio@personal
```

After installing, start a new Codex conversation so the new skills and MCP tools are loaded cleanly.

## Usage

### Open The Canvas

Ask Codex:

```text
Open the Canvas Studio canvas for this project.
```

Canvas Studio starts a local service at:

```text
http://127.0.0.1:43218/
```

Canvas data is saved in the active project:

```text
canvas-studio/pages/<page-id>/canvas-studio-canvas.json
canvas-studio/pages/<page-id>/assets/
```

![Open Canvas Studio canvas in Codex](assets/open-canvas.png)

### Generate A New Image

1. Open the Canvas Studio canvas.
2. Create and select an AI image holder on the canvas.
3. Describe the image you want Codex to generate, for example:

```text
Generate a new image into the selected Canvas Studio AI image holder.
```

Codex reads the selected holder, matches its aspect ratio, generates the image, and inserts it into the holder.

![Generate and insert a new image with Canvas Studio](assets/generate-image.png)

### Generate From An Annotation Screenshot

1. Annotate an image on the Canvas Studio canvas.
2. Take a screenshot of the annotated image and send it to Codex.
3. Use this prompt:

```text
Use my Canvas Studio annotation screenshot to generate a clean revised image beside the original.
```

Codex reads the notes and arrows in the screenshot, generates a clean revised image without annotation artifacts, and places it beside the original. The original image and annotations are not deleted or moved.

![Generate a revised image from a Canvas Studio annotation screenshot](assets/annotation-edit.png)

## Skills

- `canvas-studio:canvas-studio-open-canvas`: open the local Canvas Studio canvas.
- `canvas-studio:canvas-studio-image-gen`: insert a generated image into the selected AI image holder.
- `canvas-studio:canvas-studio-image-edit`: generate a revised image from a user-provided Canvas Studio annotation screenshot.

## Local Development

```bash
npm install
npm run dev
npm run build
```

You can also start the canvas service directly and pass the active user project directory:

```bash
./scripts/start-canvas.sh /path/to/user/project
```

Useful environment variables:

- `CANVAS_STUDIO_PORT`: local service port, default `43218`.
- `CANVAS_STUDIO_PROJECT_DIR`: the user project directory that owns the canvas data.
- `CANVAS_STUDIO_CANVAS_DIR`: canvas data directory, default `$CANVAS_STUDIO_PROJECT_DIR/canvas-studio`.

## Developer

ZHONG XIN  
zhongxin123456@gmail.com  
https://www.jiqiren.ai

## Acknowledgements

Canvas Studio's canvas experience is built on top of [tldraw/tldraw](https://github.com/tldraw/tldraw).
