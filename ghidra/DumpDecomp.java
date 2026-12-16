// Decompile all functions whose entry point is in [lo, hi) and print the C.
// Usage: -postScript DumpDecomp.java <lo_hex> <hi_hex>
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;

public class DumpDecomp extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        long lo = Long.parseLong(args[0], 16);
        long hi = Long.parseLong(args[1], 16);

        DecompInterface di = new DecompInterface();
        di.openProgram(currentProgram);

        FunctionManager fm = currentProgram.getFunctionManager();
        for (Function f : fm.getFunctions(true)) {
            long a = f.getEntryPoint().getOffset();
            if (a < lo || a >= hi)
                continue;
            DecompileResults r = di.decompileFunction(f, 120, monitor);
            println("// ==== " + f.getName() + " @ " + f.getEntryPoint() + " ====");
            if (r.getDecompiledFunction() != null)
                println(r.getDecompiledFunction().getC());
            else
                println("// decompile failed");
        }
        di.dispose();
    }
}
