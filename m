Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392260;
	b=fetBPC/q2aM4r1UPlmqb0fUovy1dBsn7coLJP2Q5OUYaOHvqRZ2BasI4HHWBBYdhnKX1
	 4qB32zYQYKgN6cG5EyxQMZbcTWiqv/nkMOAgve77IBsZWTxHJHiQxvQFRLkkeIdmCzeNO
	 0cK32/ZijS1ij1A5rYAdJRNVjp4CGTxWevwdgQjsOLDIySOYJlprZZIf0hoXeq2pPteGz
	 oXZrpINWYeJ/4GKJqc28lB21Rbt7H4zOFJxbQ22a2LaMF9nxQ/+cv9zixm991cdGEg7Cu
	 F23KnWDna/yshOQgMdc0qgIzlChgyBTIHIyCWUIrt1dHH3QIzS1tsMI1WltdiCcFP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
	b=I+Ro5HrDRSX4caxiTy24RZjOhpCb6A4jS7haHkiklPsTb+cCLwpQHHGkLdLq1GtO9sxO
	 Mfglp61x1yemuckofFAyV5dH4Qt0U1YhuxJHE4EfLwp4Yxfrp5ZAyQSRkg1dZUkBRLWRy
	 8dBjPhRstJK5NI84QJ4nHa1ClvwDqjMJ3JvzOcpY4s+xbjRzmPx+9UR5Xk/LI8H3aSwOI
	 mp2Z20VNiz0hDa7ULKrTFpiMv08yHDNbImzSEAsTl3OpgrG0Q/GzKQU9Pc1kMxRcoOkaT
	 K7urEpDAo3RL1ZPsako6VRYa9nEVmu39DMk7JvKaxnC5+jDBVxsXWpsgk43wNiT0GcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJqRfyKv;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6B3606A327
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6B3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJqRfyKv
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1012403b3a.2
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 19:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392258; x=1797997058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=UJqRfyKvoC40Fhir8B/1G9y8mparmmzuGKcR4jE0hdJTjRQBIbPMKlhxN7kFcRd2s/
         AvV1sLPiSpa/FG7DP+BbBjEWsxrGSYsm0HmPCHEAlsUJDG5Uw5t7VS6fdaaGa1pWHujq
         AINgOkA/kQkUKfHVYbOJa1AQz5/LQAMqvPmoq3HrVXnWfcQXkd1oVkyjDyV0By4CmXMw
         7QxOpy3SJAZ5s/KD/VZ71SjzbTsdt65MvCaB7FmzQW9KWc/+/JVXXH32owA3sC/iOovq
         qTzKb5wi9+Mz5jL/JCUfrSRPW7M1vywtH/kpTU0bkZbX1rZTOuVMPb7qxmPVUM/ixYw9
         W+PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392258; x=1797997058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhJ3ZvjchRsaNprXEL7YPVEotj6diO829R5kSYaC2cg=;
        b=GabAGwJdcoZ4h4vyQt2SYuvlQdUGeXKjO5rZ9Hxi0bK03oYD01jCWsneQt4QErSb2i
         BfuvmnyvqdU84KXC59kggyB/mCGdhjtPjcSHW72PGiu2zPdE5bi/p7UXRSN7oErB3/BC
         7ytDWAsror9Bvunps0YCKZc/HL+ivD2kUBpnbkXbRaBIToe0/aci8b/kJfUbtk7p7lZ3
         +L3y4HDhj3BKJ/kPHD6MzY2hWYKpUG/TtwIG71xDMtSGbFnMvjdFSCM3Jeoa7YoaFWxD
         ZLcYxUuQZnl9WaAXBmlE6lU18n/uaHoQ7s3+b7hCXZZYeSyx0nHt/YnrV2HCYiqFRfNc
         PfdA==
X-Forwarded-Encrypted: i=1; AL+hErHM20Q5njrg1bVxHHh5Qo9VB+3MIjFQnFwPPOxE1fZzfjGX431yI1d32tQOo8c96oaNYDsxoZIiehX6unTBQHAK@vger.kernel.org
X-Gm-Message-State: AB4q+uGQewK//7dFo5NeSQ1T54JGzc84jJqrfnQ0jL9s0NmjIxoaOZAX
	GveRXow9Mq83px3D4ExOZ2wdtHm2yA/zU3ELHAYeecWF+jxO+ASfI7aJ
X-Gm-Gg: AZFdTZdAKZAMOkhZeklEO8lKsxzRNzLVc79tLVpeyxIp1UiHhqeKec9XsS2pFGX8m0b
	XkDnDvZjET29eQGIq+C8FOj7mkOJi/+BjVfWTNyn+nNId1wrHJyqDbCmIkSQiiqbe5wg3mFwuY2
	aNndeJ7aGv+hHuiFq5E+moMI8fOULry7pcgIIVzIEg2feKtnljKv/4VBW2F5r+oxfcKeSQd7nMP
	dR4eSpfWv7g0qUqcwxj6voR6nNzOoBsNwkqnw8kxAG3wzdvIZqeQ/x30hRJlUWJA2bhjN4C9zD3
	k6epTfmaZFikDZi0pIxNBYPvxoVzDYwbsEg/Xy1PM6SoopK1TxCnumU/GHMiUg43vX15kTZ+G/P
	hLQFx4vxLeTwm4ltfMqInF42YqsTeEhDa1NFewURxbQTyj3RfKWlS0fXaEc9T5YVZq+nTWqpVfY
	IhZGxGT7oVkMZuHJTKAwUsU1kNYKzfO41/Yhu8538JEET4wcU3agJq+0S2OJvFYtu728HUMj4l0
	tTt51eTNrwDOhcfkPh8skz4MB9Fp6488/CuBGbJ5C2qH4esimRZ3UJmBC5S/Pp69wcVtdB+wsgo
	2Nxl3E4/p3Sdn33LZuyiNDBR/nkWFdir42ccnQHRFRj44uLqPRqn1x7j+sR8I/MhollE
X-Received: by 2002:a05:6a00:1819:b0:8e7:3a0:a7ff with SMTP id d2e1a72fcca58-8f08d6c5616mr935634b3a.35.1797392258079;
        Tue, 15 Dec 2026 19:37:38 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:37 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 3/3] ARM: dts: aspeed-g6: Add SWVIC and SSP nodes
Date: Wed, 16 Dec 2026 09:06:59 +0530
Message-ID: <20261216033659.46486-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The SWVIC address and Cortex-A7 interrupt routing are fixed by the
AST2600. Its SSP also has fixed SCU controls and can use two of the
doorbell channels for queue notifications.

Leave the SSP disabled until a board supplies a dedicated DDR window
and opts into SSP ownership.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g6.dtsi | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
index edf4b74f5aba..3b2e66c2460e 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
@@ -72,6 +72,35 @@ timer {
 		always-on;
 	};
 
+	swvic: mailbox@1e6c0000 {
+		compatible = "aspeed,ast2600-swvic";
+		reg = <0x1e6c0000 0x80>;
+		interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+	};
+
+	ssp: remoteproc {
+		compatible = "aspeed,ast2600-ssp";
+		mboxes = <&swvic 0>, <&swvic 1>;
+		mbox-names = "vq0", "vq1";
+		aspeed,scu = <&syscon>;
+		status = "disabled";
+	};
+
 	edac: sdram@1e6e0000 {
 		compatible = "aspeed,ast2600-sdram-edac";
 		reg = <0x1e6e0000 0x174>;
-- 
2.47.3

