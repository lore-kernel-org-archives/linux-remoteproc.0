Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581483;
	b=N6ajiIcUmZ6y3V+tiAAlDFi3K6c7/tNG/R2AKXD/q5hQaehRX/dqB1v3jL4P3jAkJ5mq
	 1wkeuAvBX5NmgMX72LdHNdHsNPl80P1PRgISMKVL16512MvtyhMOLKwtAvkShSOLgewAR
	 WZM/B9FONwuyed5PoIF2jgWkPUbnsrMLDEqnRU3WXhoiFMZmNh5gfTWrb5lQZo97zHv+F
	 Oy/iUNdnncKNZ7QFaXq4i2BtLdCmGfi3x8xFqKZa+VL0MI5pLTqApv+UMlVyG/2RyrzhJ
	 wbTfJv47dRDmcwtdhB0kb0AkkgzSgBCbJvj1QsgexVv3YWfva+xAuSKAqN8w4CgPl1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+UGSQlI+pvjE5Qwzcf02ozCZvi2u8jwIRQd7GMyROqQ=;
	b=CpSP6pz1NTbdF4MIEQqcnwuEiT0p7/s5kR8vc6CjVWM2d5dcuECI5g2QoMK95Jg8qBQL
	 mJGMY6FnvDhCorqCv49VIQqx2JXopJnhx9Z08evJ16UeZPVasCGQ3QoTFjL5G5FGhnsuo
	 9lVyyvO47xtt8sU+IpUPNMR8+XEPfYRbbDBmDnyVFsjN2RvJYONjDlAz+WfpFd5lcrW4X
	 QXNoroP0KmKWg4Fu9km0ssuLKkd4WhpClyHvIfWDtlMOnW/BEDHvSQlqFE3wg+TKjRljV
	 obcF8PplW2CUPpTMmkyWwhsS+4mVi8Rd4EKK9wuEY2nFXr87f9SYk+i/8j3cw68bAjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOjZ29Ii;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C257606A322
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 18:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C257606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOjZ29Ii
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so2055398eec.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 06 Dec 2026 10:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581481; x=1797186281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UGSQlI+pvjE5Qwzcf02ozCZvi2u8jwIRQd7GMyROqQ=;
        b=vOjZ29IienAjktXyRJPs/EcB4QI1WIbpnO9cbcMm/Jb5e+2ZHgw+v3QSoFWtLpaN9P
         xBshqrpoZ86fUYbFCYwV79oKXI2I1dwjHz+nK5soep5HA59nKhwXDNB/AHC1z3Mli5+O
         hVtVjzfRcv86CkmTjxBvIj4H5ce+qnKbNlAIgvX6WOUgoRaPN73ZMylEWnUfBWMBeT5z
         ZdVfDRr0eci81u1w3pzTbRWhJa/YwzE+c7tuXP6BIxWAM5D9ZGF7k5wF/pOjmKYy1h1e
         zHuEB0T92/Uie3xYPcmQYJfM0/nk/fsGfMUveDrtCA/5B8OaPTcBn7l2YNVpNE1Ia+ZQ
         ZlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581481; x=1797186281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+UGSQlI+pvjE5Qwzcf02ozCZvi2u8jwIRQd7GMyROqQ=;
        b=ry+KaSwwqiidP21NDdF1IQ46xkr/3qcuji7ltl4qnVYR1GiBHQWfqzINUJw0T0PzPZ
         xOiljMMzRnKQXp+FaYMx98USUHMc83NfNRffawLx2eDqoFblLh4RahhvjL9C/X8KYC/V
         Lrzs1rhFQ9eIQhOD+nIb/cb+abwyrD6Dhz4Dr2iZOLMLUH8+it2+VZhtgjaV7+sOeJBg
         15ALjld52Pk0A5W5FdxDZucF4PKuc73XRY7Q2eSoN0CmIdbpvPssFnS1JVgwlbtfWnT1
         xmxNByfKciWsGyHQ96j/FZz6hszc0MruHt2x+pLzBxWVbBFpHw90ejDKKeDHIbQg//l1
         dMAw==
X-Gm-Message-State: AB4q+uFBR/ajYTPQSo2REB1164IfBI/eBDFxaISSI6u+Vr7KMbbcHn+p
	KQyRP+CJMCyi3Wss9ctiRDZxc9Gocr0+Az6HyVfH8OYxQnfD8JUUExBYt9f8uA==
X-Gm-Gg: AZFdTZdjWf/AcTtz606DLAs5hzzi36ciX9EDb1+UImkWJtyA0Agvb3EcFr/Gv6PzXC9
	1Bzas9Etl0l3wji9YYN83oU4w/oa4xNpBIXqxn80dNUltrtrRvXVyJD2sL1a7jiUyKAgOF4gfnZ
	YjqC+YLAjp49yHQNzXn6ZHkVKVtEHV3ONXuw5OMgCmm0ij2xe3xRv9TefKOSlYJhW+g30vxtvb9
	iSnWiLKIkujaMBovMLUW0SFzmk3eOOApSx1phEVQGxEf64Kc5MKas+DxenOkzmSLDmHnkO/ZV74
	bQ/VjYDdF+CxG9vgptNdHS3MeBdlwFC9YEm6D8Pe+hgfF2tj+g7sTzMvUGaluOfSN02+RfsmOa4
	sa+typ80KnGzQGBgLuEYm1XIGy/fBE8lfkiwyhqSo2ND+euhV1H4NGJRgTOJxeyC8DBvt42kxir
	/bDfqLJ8dXY5vmqinLy32N+8emexYoFrswBa0EiCxilmImSh/nweg2Iwh0+z2LAW98ATrp5EP+Z
	DYMqTIqwrxElvm2fT0qHbKaXqxt4BvXPA4a9yf1vrCU2BYveNlmfXkxj60LwBBdLgcpwwiewQaq
	u6XP2AOBeMk0l+gblsshO5lwi5BuHgBTe2qJ/p3+RCzA9Xc=
X-Received: by 2002:a05:7300:d205:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-38752133efamr9042749eec.20.1796581481455;
        Sun, 06 Dec 2026 10:24:41 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:41 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 4/6] remoteproc: Add fail-closed AST2600 SSP bring-up driver
Date: Sun,  6 Dec 2026 23:53:02 +0530
Message-ID: <20261206182304.105150-5-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Register the SSP for manual remoteproc boot and validate the entire
Cortex-M3 counter ELF layout. Block prepare, load and start until the
AST2600 A3 DDR quiescence condition is established. The ASPEED SDK
loader provides a reference for the DDR window and SCU sequence.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728ff06f9c7fe78953a7c9
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/remoteproc/Kconfig                    | 13 +++
 drivers/remoteproc/Makefile                   |  1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c       | 98 +++++++++++++++++++
 drivers/remoteproc/aspeed_ast2600_ssp_elf.h   | 84 ++++++++++++++++
 .../remoteproc/aspeed_ast2600_ssp_layout.h    | 12 +++
 5 files changed, 208 insertions(+)
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_elf.h
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp_layout.h

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..4f90b96d3762 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -23,6 +23,19 @@ config REMOTEPROC_CDEV
 
 	  It's safe to say N if you don't want to use this interface.
 
+config ASPEED_AST2600_SSP_REMOTEPROC
+	tristate "ASPEED AST2600 SSP remoteproc bring-up support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on !CPU_BIG_ENDIAN
+	help
+	  Enable this for AST2600 SSP bring-up with the B650D4U lab
+	  Device Tree. It lets developers verify remoteproc registration,
+	  counter firmware validation, and rejection of manual start
+	  before the driver writes firmware to SSP memory.
+
+	  Firmware loading and SSP execution remain blocked pending
+	  verification of DDR quiescence. If unsure, say N.
+
 config AMD_MBV_BRAM_REMOTEPROC
 	tristate "AMD MicroBlaze/V BRAM-based remoteproc support"
 	depends on OF && COMMON_CLK && (GPIOLIB || COMPILE_TEST)
diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
index 689686de0d41..761c7ffdcd0a 100644
--- a/drivers/remoteproc/Makefile
+++ b/drivers/remoteproc/Makefile
@@ -11,6 +11,7 @@ remoteproc-y				+= remoteproc_sysfs.o
 remoteproc-y				+= remoteproc_virtio.o
 remoteproc-y				+= remoteproc_elf_loader.o
 obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
+obj-$(CONFIG_ASPEED_AST2600_SSP_REMOTEPROC) += aspeed_ast2600_ssp.o
 obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
 obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
 obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc/aspeed_ast2600_ssp.c
new file mode 100644
index 000000000000..955ffd30d33c
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp.c
@@ -0,0 +1,98 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/elf.h>
+#include <linux/firmware.h>
+#include <linux/ioport.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+#include <linux/remoteproc.h>
+#include <linux/sizes.h>
+
+#include "aspeed_ast2600_ssp_elf.h"
+
+static int ast2600_ssp_sanity_check(struct rproc *rproc, const struct firmware *fw)
+{
+	return ast2600_ssp_validate_elf(fw->data, fw->size);
+}
+
+static int ast2600_ssp_prepare(struct rproc *rproc)
+{
+	/*
+	 * SCU reset readback and the reset event log do not establish that
+	 * outstanding SSP DDR transactions have drained or been canceled.
+	 */
+	dev_err(&rproc->dev, "SSP DDR quiescence is unverified\n");
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_load(struct rproc *rproc, const struct firmware *fw)
+{
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_start(struct rproc *rproc)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct rproc_ops ast2600_ssp_ops = {
+	.prepare = ast2600_ssp_prepare,
+	.sanity_check = ast2600_ssp_sanity_check,
+	/* An explicit load op keeps the core from installing default ELF ops. */
+	.load = ast2600_ssp_load,
+	.start = ast2600_ssp_start,
+};
+
+static int ast2600_ssp_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct resource memory;
+	struct rproc *rproc;
+	int ret;
+
+	struct device_node *region __free(device_node) =
+		of_parse_phandle(dev->of_node, "memory-region", 0);
+	if (!region || !of_property_read_bool(region, "no-map") ||
+	    of_property_read_bool(region, "reusable"))
+		return dev_err_probe(dev, -EINVAL, "expected a dedicated no-map memory-region\n");
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &memory);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not resolve SSP memory reservation\n");
+
+	/*
+	 * SCUA04 encodes the DDR base in 1 MiB units. Use the SDK's lab
+	 * window size and ensure its one-past-end limit fits in 32 bits.
+	 */
+	if (!IS_ALIGNED(memory.start, SZ_1M) ||
+	    resource_size(&memory) != SZ_32M || memory.end >= U32_MAX)
+		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window\n");
+
+	rproc = devm_rproc_alloc(dev, dev_name(dev), &ast2600_ssp_ops,
+				 "ast2600-ssp-counter.elf", 0);
+	if (!rproc)
+		return -ENOMEM;
+
+	rproc->auto_boot = false;
+
+	return devm_rproc_add(dev, rproc);
+}
+
+static const struct of_device_id ast2600_ssp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-ssp" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, ast2600_ssp_of_match);
+
+static struct platform_driver ast2600_ssp_driver = {
+	.probe = ast2600_ssp_probe,
+	.driver = {
+		.name = "ast2600-ssp-remoteproc",
+		.of_match_table = ast2600_ssp_of_match,
+	},
+};
+module_platform_driver(ast2600_ssp_driver);
+
+MODULE_DESCRIPTION("ASPEED AST2600 SSP remoteproc bring-up driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp_elf.h b/drivers/remoteproc/aspeed_ast2600_ssp_elf.h
new file mode 100644
index 000000000000..ad5c68f133d0
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp_elf.h
@@ -0,0 +1,84 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef ASPEED_AST2600_SSP_ELF_H
+#define ASPEED_AST2600_SSP_ELF_H
+
+#include "aspeed_ast2600_ssp_layout.h"
+
+#define AST2600_SSP_MAX_PHDRS	16
+#define AST2600_SSP_VECTOR_SIZE	64
+
+/* The counter image and its loader both use little-endian ELF32. */
+static inline int ast2600_ssp_validate_elf(const void *data, size_t size)
+{
+	const unsigned char *image = data;
+	struct {
+		Elf32_Addr start;
+		Elf32_Addr end;
+	} ranges[AST2600_SSP_MAX_PHDRS];
+	unsigned int i, j, nranges = 0;
+	bool have_vectors = false, have_entry = false;
+	struct elf32_hdr ehdr;
+	Elf32_Addr entry;
+
+	if (size < sizeof(ehdr))
+		return -EINVAL;
+
+	memcpy(&ehdr, image, sizeof(ehdr));
+	if (memcmp(ehdr.e_ident, ELFMAG, SELFMAG) ||
+	    ehdr.e_ident[EI_CLASS] != ELFCLASS32 ||
+	    ehdr.e_ident[EI_DATA] != ELFDATA2LSB ||
+	    ehdr.e_ident[EI_VERSION] != EV_CURRENT ||
+	    ehdr.e_version != EV_CURRENT || ehdr.e_type != ET_EXEC ||
+	    ehdr.e_machine != EM_ARM || ehdr.e_ehsize != sizeof(ehdr) ||
+	    ehdr.e_phentsize != sizeof(struct elf32_phdr) ||
+	    !ehdr.e_phnum || ehdr.e_phnum > AST2600_SSP_MAX_PHDRS ||
+	    ehdr.e_phoff < sizeof(ehdr) || ehdr.e_phoff > size ||
+	    ehdr.e_phnum > (size - ehdr.e_phoff) / sizeof(struct elf32_phdr) ||
+	    !(ehdr.e_entry & 1))
+		return -EINVAL;
+
+	entry = ehdr.e_entry & ~1U;
+	for (i = 0; i < ehdr.e_phnum; i++) {
+		struct elf32_phdr phdr;
+
+		memcpy(&phdr, image + ehdr.e_phoff + i * sizeof(phdr), sizeof(phdr));
+		if (phdr.p_type != PT_LOAD)
+			continue;
+
+		/* Check by subtraction before adding any untrusted size. */
+		if (!phdr.p_memsz || phdr.p_filesz > phdr.p_memsz ||
+		    phdr.p_offset > size || phdr.p_filesz > size - phdr.p_offset ||
+		    phdr.p_vaddr != phdr.p_paddr ||
+		    phdr.p_paddr >= AST2600_SSP_STACK_BASE ||
+		    phdr.p_memsz > AST2600_SSP_STACK_BASE - phdr.p_paddr)
+			return -EINVAL;
+
+		ranges[nranges].start = phdr.p_paddr;
+		ranges[nranges].end = phdr.p_paddr + phdr.p_memsz;
+		for (j = 0; j < nranges; j++)
+			if (ranges[nranges].start < ranges[j].end &&
+			    ranges[j].start < ranges[nranges].end)
+				return -EINVAL;
+		nranges++;
+
+		if (phdr.p_paddr == AST2600_SSP_VECTOR_BASE) {
+			Elf32_Addr vectors[2];
+
+			if (phdr.p_filesz < AST2600_SSP_VECTOR_SIZE)
+				return -EINVAL;
+			memcpy(vectors, image + phdr.p_offset, sizeof(vectors));
+			if (vectors[0] != AST2600_SSP_STACK_TOP ||
+			    vectors[1] != ehdr.e_entry)
+				return -EINVAL;
+			have_vectors = true;
+		}
+
+		if ((phdr.p_flags & PF_X) && entry >= phdr.p_paddr &&
+		    entry - phdr.p_paddr < phdr.p_filesz)
+			have_entry = true;
+	}
+
+	return have_vectors && have_entry ? 0 : -EINVAL;
+}
+
+#endif
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp_layout.h b/drivers/remoteproc/aspeed_ast2600_ssp_layout.h
new file mode 100644
index 000000000000..c51442236c6f
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp_layout.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef ASPEED_AST2600_SSP_LAYOUT_H
+#define ASPEED_AST2600_SSP_LAYOUT_H
+
+/* M3 device addresses for the counter test image. */
+#define AST2600_SSP_VECTOR_BASE	0x00000000
+#define AST2600_SSP_STACK_BASE	0x0000e000
+#define AST2600_SSP_STACK_TOP	0x0000f000
+#define AST2600_SSP_COUNTER	0x0000f000
+#define AST2600_SSP_RUN_ID	0x0000f004
+
+#endif
-- 
2.47.3

