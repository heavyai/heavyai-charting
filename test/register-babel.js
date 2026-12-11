// SPDX-FileCopyrightText: Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
// SPDX-License-Identifier: Apache-2.0

require("@babel/register")({
  ignore: [/node_modules[\\/](?!legendables)/],
  plugins: [
    function resolveDataLayer() {
      return {
        visitor: {
          ImportDeclaration({ node }) {
            if (node.source.value === "@heavyai/data-layer") {
              // Match webpack's alias to the bundle inside the Metis monorepo.
              node.source.value = require.resolve(
                "@heavyai/data-layer/packages/data-layer/dist/heavyai-data-layer.js"
              )
            }
          }
        }
      }
    }
  ]
})
