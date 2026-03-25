const _ = require('lodash');
const libA = require('@myorg/lib-a');

console.log('App lodash:', _.VERSION);
console.log('lib-a lodash:', libA.version());
console.log('lib-a -> lib-b lodash:', libA.libBVersion());
console.log(libA.greeting('webpack'));
