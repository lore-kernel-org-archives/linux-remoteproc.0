Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873164;
	b=S0HdmNoSpd1rd6acVXX/VlpjpdPamfji7YK8HVd+atVPr8ndJH4JcHpEeDPlzg2mxPH4
	 LRS8eMhrdely0Z3XRQ7B5UvVRKO51883V9Y04G+ri2P6/XnUXCPe0D6uXGKul3SHHFlfN
	 g15Fg8KStUfMsV2mB+VPcGV7pBGHM3yyZ6GXjXPP/kjsfuj45AW52nt67ziip/ZryEp73
	 unjrjMZJoYRNFGQYIHETxQoNY0wgqFa2cuT9ITHdhO87o0vjmEMykDjRa0Ru3+figPQP4
	 BvziIUWaUELAMZBGjY/je2v7KuWmuYKaGp4Il3O1+2J92+vjfu2z6BTytO3Zj8RKJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
	b=Eky8MOctPgquS3pJd01nWhe9BzbYkCGavTAztMvVp5wqzMSD1g1h5/Yw6pdMct3YFWmQ
	 Uz1OuJkg1HZTAmmfGAh1ktp0zVu3GatuvIfxsChragfQkeYu5CEFc7l4lD4/+o/GxgTkb
	 b/mYrRwsekChAhMlDAXNrq5TuGOv14CaUR2dUQk+k0ZoLasfkSGnMWBUpQCA+gF612vSJ
	 EyLNIcdMLWu7T1P0XbsTrSYdgdzwXWTE7OWt5W5YeUtemioMHXmtPqDcNErxbyQwXoEcJ
	 N4Nt6SCM3BtqEqyj2YzzryECTHloUIVlIbuX4WhONFgZ++Y3f85xBgMYeZ3/jVYU9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK1tK7YJ;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432E6606A330
	for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 17:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432E6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK1tK7YJ
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-864d8135184so2763332a34.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 21 Dec 2026 09:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873163; x=1798477963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=RK1tK7YJwnKFs7k839nR/uQDvfLalwzcML/2CtLFrPlt0aGVG/uT8SD7EF4sKqcttx
         fCN/4T+o9I41ll5lycyfe0PmDFnE3vqsp3aYcgR9tEZOQcCwK48IfPbVliiBeWIm7+SK
         yYxN/OC73Kd2AK9TowKf3RkFAWt1rVLFFKeN/Xjxxfcqt4SuEWI+TrlmbilAHGm3Cm8V
         QCEkTgnt4SrdZpQx21iA3KYEWu0ojkV5u0zkiFD5elFesrqFwhuZym4HHNrZh9jJMxMt
         deaegYVjiosVP6yvFM5bdxHjjSemVFvTtyZFb7M2HlDeYrQ4159PK/eNVZdjxDGYvP2b
         QY2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873163; x=1798477963;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=w5XhQKC0Bl+dFzy/8ddmco6nDrekNIrUUf6mx5+lsM0bln9v6coBlhiit46V2tvD3j
         V+Ec97mnoVjCQK/p4oxHfnskuG4Fvr2y0gf8koxTgaHnH+scPicX0ayIMRb/txW794ot
         OU6jd0Tul8PloxOoQcT8ZpJ1Aipt9E9lx/bqT9e4nCzTwEb+F0Cf0AVfgeOMf6aTAeKR
         06xcLxjDwxV0rzGy7I3InirCKT36qvfDGt8jWTi/iXDVQBvONGP48sxDr782RLCLPY6y
         YZI9WiIfYr2dyv5HQxSJCc0fBEiLkqEUcxmvJn4+Y6PsdAJNcfhSQEZKXwy0MqHG8zYh
         7MGw==
X-Forwarded-Encrypted: i=1; AL+hErEIV8RjRLcdaGXPNMppeBp/X9yUIRG2uLm3VWP2pZYSPYb5u8Wy+56aYQ64Hcs6vR8oqFBGypGxPwLmpoDGlRJb@vger.kernel.org
X-Gm-Message-State: AB4q+uE/e0+GhYog6NMyCINd5hDXX/RfIS5fvaeyTSyJ/7tF603dbo+3
	LgylKTbDGdrr8N2cdXxGK8ydbfhwI4Ww/D+sZuPmdfSeMl6BH8le8qcg
X-Gm-Gg: AZFdTZcmFMr0oc/O3wdwX+dFrYEdGx8OwUtfEY+HK7Tr76T6fh7yz404qZs+x7nW8RA
	8KsB6pS3GeRyIaAIB0xAIDqMIizsfxwNYA80tPU4j0OpSD26CY0pNDIhxYhCX/LW4N+/wxom4vw
	Ta1cNvJ3QtOOA4HU430rJje6jGyl5CgMdnbifGZnGWD/X0ChQeqNgwRGiR+JFTPnSs2mx6QDU3h
	wB7qc5I3LxzmAmFAcS+PtImYMy+jUhY9hkj7mPnTSEOjtRkTtaa0uhHglWUzsXdEgRIBlXWAlsT
	44AsBbW4t/jx6bCirBdEHsqMHW36BsgQ0qVMcRzW0+QkIYPUDrRUBTuh6z0wqcXz3Z+4sDc1XYh
	4FuGwCzk/lJ6q3AlSUncLf9Qml/qNN3Gwb1+TUiAljfJvC0yiGDRuwwCX+ffalux0jW9vOo9ztK
	DMFFz74z9WHVfhaTb/wmBsCnarSZ1QBF30F12aHtoLavLWJkOtyENKochq9uTDXdansu0ydDzIq
	QP+YcramY6tVYhUqcmqjglyv7x5A9/iJcH7OAipkypFnYExPnxphfd3bHTwTrBxWi9WJsQ8/05V
	DDj9bvyFSReq/yyJbpcKdua6HWBoH594HO/e/ru8TiwaVijuSb4vr/jJwDCJq6t8Fjs4i33CdIt
	R9xuDvDHd0K0j
X-Received: by 2002:a05:6830:a20c:20b0:862:c62a:aa92 with SMTP id 46e09a7af769-8664ba30c53mr4260407a34.8.1797873163077;
        Mon, 21 Dec 2026 09:12:43 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm4557980a34.18.2026.12.21.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:42 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tim Michals <tcmichals@gmail.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 11:12:26 -0600
Message-ID: <20261221171226.2103024-1-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261102-warping-victorious-shrew-7cee1e@quoll>
References: <20261101185735.762559-1-tcmichals@gmail.com> <20261101185735.762559-4-tcmichals@gmail.com> <20261102-warping-victorious-shrew-7cee1e@quoll>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 02, 2026 at 11:19:54AM +0100, Krzysztof Kozlowski wrote:
> and here, same comments as for v2.

Yes, v3 did not explain why memory-region can have fewer than three
entries. v4 does.

Which regions are needed depends on how the firmware loaded into the
E906 is built, not on the SoC:

- vram: the virtio vring and buffer pool, a shared-dma-pool. Needed
  only by firmware that uses virtio (rpmsg). The pool can be in DRAM
  or in one of the E906 SRAMs.
- dram: firmware code and data in DRAM. Needed only by firmware linked
  to run from DRAM; firmware linked to the two SRAMs has no DRAM
  sections.
- trace: the trace buffer. Needed only by firmware that has one.

So firmware that runs only from the SRAMs and does not use virtio
needs no memory-region at all. When the property is present, vram is
always first, then dram and trace, in that order. v4 says this in the
binding description, the same way xlnx,zynqmp-r5fss describes its
optional virtio regions. fsl,imx-rproc also has minItems: 1 on
memory-region-names since commit ebb21cc5d1c0 ("dt-bindings:
remoteproc: imx_rproc: Document memory-region-names to avoid implicit
ABI").

The crash interrupt is dropped: the A523 has no line for it.

v4: https://lore.kernel.org/r/20261221165702.2096171-1-tcmichals@gmail.com

Thanks,
Tim
