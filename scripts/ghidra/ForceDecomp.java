// Force-decompile: disassemble at the given address, create the function if
// missing, and decompile it.
// Usage: -postScript ForceDecomp.java c0011090
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;

public class ForceDecomp extends GhidraScript {
    @Override
    public void run() throws Exception {
        DecompInterface di = new DecompInterface();
        di.openProgram(currentProgram);

        for (String arg : getScriptArgs()) {
            Address addr = currentProgram.getAddressFactory()
                    .getDefaultAddressSpace()
                    .getAddress(Long.parseLong(arg, 16));

            Function f = getFunctionAt(addr);
            if (f == null) {
                // make sure instructions exist
                Instruction insn = getInstructionAt(addr);
                if (insn == null) {
                    disassemble(addr);
                }
                f = createFunction(addr, null);
            }
            println("// ==== function @ " + addr + " : " +
                    (f != null ? f.getName() : "(creation failed)") + " ====");
            if (f == null)
                continue;

            DecompileResults r = di.decompileFunction(f, 180, monitor);
            if (r.getDecompiledFunction() != null)
                println(r.getDecompiledFunction().getC());
            else
                println("// decompile failed: " + r.getErrorMessage());
        }
        di.dispose();
    }
}
