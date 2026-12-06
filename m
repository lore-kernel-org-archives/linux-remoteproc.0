Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581489;
	b=t0xSJuc3YhAAzK46VrH/UgEakMtczFkTC9Ov1+ltn0hnWOKLR81RKT9g0M+Oqmep0ffr
	 javHA1wjFSKQXMPBYOfXryhYT2yV1S9X0J+nZItogHmkGzk4RaaaeBtvT5wtGVfKJaE6x
	 cnYwcFz4hohEH8U8ac/2bKxMf3HnGI+ryvuW9PEjY28gaKks1tsF6njOWn9jvnh755/4t
	 e45pCwabIA6F0SCkK6gnFd9cSK0PzTBPBkRrgWL1bAaS4WTyTuicCMsyVynVzO/2LpuGD
	 FE6BSS1uWqQYD7GD+OgyCz2Lt36aovy6X1CkKddViOvUFyTycw21UerakGi/GrvrNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
	b=eLmttMzoNq3fixJzbYBdAb5HD9mdzcWbb/TUuhFYXtVPGyqADozPrU8Jigr+Acm07ztf
	 VYKEaE2IgDoN3wOP+d5B2wocwoJW0fb4DWTPTXKdzlgYy5Xw9pMAbYszJXaTYCJQcU9mC
	 bQmhUzeeZlfAK/VUk00CUs3DTY0ZpMQBUrtZ7JgOCF/s+zBIIjts8J0zFDYR6NsE9FGQ8
	 Auqrmi/c8Vf/TwGXy9+9XcuoABH/cnNZLVoSIkLObA+D0u1b7GsXqoNHMc9jLIGZl5jW1
	 sYZPxODHs2OUOvBVmqiVQAIWB5QVVz7+EB//g+ScVErXryxK67gsT3JuSTbUtYOVEFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hv7leF/8";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6903606A31F
	for <linux-remoteproc@vger.kernel.org>; Sun,  6 Dec 2026 18:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6903606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hv7leF/8
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso3883846eec.1
        for <linux-remoteproc@vger.kernel.org>; Sun, 06 Dec 2026 10:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581488; x=1797186288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=hv7leF/8b3gR5/1PXIWl4VG88/P/OEUjSt5i9vpmJhiBqBYCOeW+60ESnYTqxO9tJY
         Q4ipSnFkRqZOKkMao0aZg6ri1b1Wv+zGVcc82iGGJ/ROqOEgJ3YR37jr/B4ZENIbJmJi
         MxHrCqJRtBTECub3ckBmcJG2ucH3b+0TXJ4Ab9ZwVidIyWM4Ht7Bv4pC4LMZEeG4bgWB
         vXsfVtNMYWcYrqiVyLO/GLcV6hgyG4lI79iwIgOu6fUGH/pRhta+CyqTTGARY6c5ai00
         BNdBIDiygpouGl42pS4dFk7D0Zd9pMP6uQzFvtkhhQPos/i1mZb3ZLl2Xu+LHBEppyM0
         kmvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581488; x=1797186288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=Dof123HZGdxV9ut4qK/8EcLphMLYcq8VF6O48vgdhOaSvqlKLiWxaN1yfMQQ9xzqgs
         I1B51j36vZFRwVlW5tKi1fwNgbYP3i0JVLEaWBuvn2aA/b0AYjLl+gRWLC3ESxgbaFPc
         gbGldtu894wld3pyI/20lf9HjLyNYHNjTvLteuNRjC5EBfpId+flbAahN7J9cbpLtPF+
         4/sQ+bsD0HxlgGA3oa82ghH5wBJWzKvFVLyE/B8T2p1R7bZq88XQ41vk/8T61QDH80Wq
         pzxzZPjdGN5VRuKXfS/JnCriMrC9z3J4bU5BvaFYE5YDUOF4xYZ5PFtw2ZIlbSU/pksZ
         mPbg==
X-Gm-Message-State: AB4q+uGQNDpiixr/+bwTOlZq6TNf4Hobo1mrkMX0vA30rMl7ayO0zzyM
	aRngGsSe2wdBi2K4pOKivQ+irYL5fTAUBaOq+AKQ/+eeMHak0SMFIDnRyvpupQ==
X-Gm-Gg: AZFdTZe1nb/b5mt5kVmyeuQ2sKksalPkP1b+7xaCorZN7x+0baTtCQil7E61oLOoXIk
	LK94Qoyp47BWXK73OpCBuvdrPnKexwtczSaPQcLSVnS7o33zbxGr0EBK97wyzTlqHWej++lsZmw
	UUHcsdELLWD+OIjMRqcPyNFKUO0I2bKVBpHFmtF0E2Yk4AohiKS9lhOYiLefvoej7QUf12D+ouw
	yF/Lrn2Emk3ZWdjEYsIq6Z2XC13I292mmpKpyubBtjo7QfrLK8guNwboLJYYzd8xD0JCzYDRWjK
	eE3E7OgeBctq4Du4j4U8NJfZXHFQvFzThdqlFOqzXz1/Ps40iuoTpUdactKfOWTdBhEG0LAU50I
	OimCxauvtH76ZDrY42tzuMBCLvrNB+OjgTVCwaVvXg04GA4Qudqzph1f93gAHe6EkIT6BBnE0/4
	/pGVXhsTPvl/Qh7Jkpl3t0OTD1BbagBPJHNEXB+wTj8f89TbKXn/FiEbQZZGGIbcm02eoc0oARy
	95n8AiHd7ZiYUpDt4qNb+IoB7rYf4DH1YcySh5XKkq4uQ7tCauOQ/Ncn3fN6x/EfTLLKHdM7005
	ALE6rON7LeKNiJjhkiOWaSPIyTm7hd0qz7p5LIslIEk+v+Q=
X-Received: by 2002:a05:7300:2a93:b0:389:9662:df38 with SMTP id 5a478bee46e88-3899662dfd1mr1663305eec.5.1796581488043;
        Sun, 06 Dec 2026 10:24:48 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:47 -0800 (PST)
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
Subject: [RFC PATCH v1 5/6] selftests: firmware: Add AST2600 SSP counter test image
Date: Sun,  6 Dec 2026 23:53:03 +0530
Message-ID: <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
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

Provide a minimal Cortex-M3 ELF source for the B650D4U SSP bring-up
test. Use the same vector, stack and observation addresses as the
driver validator.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../selftests/firmware/ast2600-ssp/counter.S  | 40 +++++++++++++++++++
 .../firmware/ast2600-ssp/counter.lds.S        | 18 +++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S

diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
new file mode 100644
index 000000000000..32f2fa8cbdd0
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+#ifndef SSP_RUN_ID
+#define SSP_RUN_ID 1
+#endif
+
+.syntax unified
+.cpu cortex-m3
+.thumb
+
+.section .vectors, "a", %progbits
+.word AST2600_SSP_STACK_TOP
+.word reset_handler
+.rept 14
+.word default_handler
+.endr
+
+.section .text, "ax", %progbits
+.global reset_handler
+.thumb_func
+reset_handler:
+	ldr	r0, =AST2600_SSP_COUNTER
+	movs	r1, #0
+	str	r1, [r0]
+	dmb	sy
+	ldr	r2, =AST2600_SSP_RUN_ID
+	ldr	r3, =SSP_RUN_ID
+	str	r3, [r2]
+	dmb	sy
+1:
+	adds	r1, #1
+	str	r1, [r0]
+	b	1b
+
+.thumb_func
+default_handler:
+	b	default_handler
+
+.ltorg
diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
new file mode 100644
index 000000000000..d6ecc6ccdfbb
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+ENTRY(reset_handler)
+
+PHDRS
+{
+	image PT_LOAD FLAGS(5);
+}
+
+SECTIONS
+{
+	.vectors AST2600_SSP_VECTOR_BASE : { KEEP(*(.vectors)) } :image
+	.text : { *(.text) } :image
+
+	ASSERT(SIZEOF(.vectors) == 64, "invalid Cortex-M3 vector table")
+	ASSERT(. <= AST2600_SSP_STACK_BASE, "image overlaps the SSP stack")
+}
-- 
2.47.3

