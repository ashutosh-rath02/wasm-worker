// Web Worker that loads and runs WASM
importScripts('hello-worker.js');

let ModuleInstance = null;

// Initialize WASM module
Module().then((m) => {
  ModuleInstance = m;
  postMessage({ type: 'ready', message: 'WASM loaded in worker!' });
});

// Handle messages from main thread
self.onmessage = function(e) {
  const { type, data } = e.data;
  
  if (type === 'compute') {
    const { functionName, args } = data;
    const startTime = performance.now();
    
    let result;
    if (functionName === 'add') {
      result = ModuleInstance._add(args[0], args[1]);
    } else if (functionName === 'heavy_computation') {
      result = ModuleInstance._heavy_computation(args[0]);
    }
    
    const endTime = performance.now();
    const duration = endTime - startTime;
    
    // Send result back to main thread
    postMessage({
      type: 'result',
      result: result,
      duration: duration
    });
  }
};

