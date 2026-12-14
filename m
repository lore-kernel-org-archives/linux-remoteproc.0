Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214220;
	b=xrfylLCzo+0pb+DOoVVxGWdzwRNawvydW13RysrET7uJMx2kdjtQsDeVY3LUp4+Kqn5e
	 07vt7S26c/X2JHEdgm81sJGcJcG6o3B4WhDDAP08f1tUt+j7r96eZXm8zgFo5kQ+CMsO/
	 ZsH4E8Sh/K8fgR0S80oLoEqQjO5WROJDqbxfQGAN0MhHzHbhjtGCS5LtelBBQOwlQRJTb
	 eFaSANdLer4Hz2dQ/Az3hPrVRTvwDRu+SGLYc3E5AlGPUCBnBOltt0ut7C/FaTlYoBgPP
	 d0A6QxqNFiqZ/OxzkQpLf2w97QiVqlb17VTxqaCa8M00SMRsN4Y8GNhYtsEBM26tqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
	b=jQnK/Q3DXmjx/JdH0ZlsU4cm1TNbjZqSybpblrcgu/ffC9Zd6KiRl4em55CdftFnQ8w+
	 jsn+P+2BBcdKeNbLyKJn9ygWKdT1J7AfkDG01QgveD9TMkZRl3/1IRDslQA/jqDz4Fgme
	 DVJy81R4EVZ2PDSIgrOKiktrgRRlfCh2tdSX7Uv2bMWcqgATyuuTSZrAp3itkJ6eW5N4o
	 wB2nc2Ne/taU4Jiv1Y1Hn0Tclzjon7/avA4REcvAXDNMKEqb+n0skiIIjeXyACwL56OnR
	 6uRSuDXrGa1l27I1EJQaTp5HVpCI5b+20rLz2EPKFuecBw2gKKbIw6IyK4zsCFYdvDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F9E606A32F
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F9E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1570343fac.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=T7O0VFEw9MP/B9gXCHz83gTrZ886TR0Ach1NMz1egjup5Exte1v8HZEtyCSmAo17wi
         SAfSdGroymMTDX9w+/PD6hcB/QfqifvyTHn5PixQvY+SWSTzzS71vaTfZaaYKoWtvxYE
         qGKRqt0M/hk17qvFgZzWOs8eaNt0ayfQhEbaciiUAgR8j7/DpuYGxQha5vZP54cGYiEV
         vIGnSBStVlBEMSsS3zUJVcVERktKzSVK/VU6Rgz1C2DFUV8sc7J3lfqgY0jrCPblkYzu
         rxOVQA5TFMjJVRt9SJf5jfR22RzvdoPA8I/b14bHG9Ti6JTEPeM53egN316DgYhawND0
         e9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214219; x=1797819019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=VwQuiTq6/84u9wh3NAAlQu+3v2eOxfBb7+5KqwKgetR/ZcgdXO7oj8J1lLEhiV7GMB
         joYcuVv7joGCQtb8yNhGQ1B0ZudNv5fRNSgmtThKzN2jhWOEvW/xZlRWVLm9+byzsc73
         5mp6hsglSY2R95uJOpZAcpiLu6CKJo2+bdRe4sXTFG40BFt9XZ9W1BxOgQUFg93+D1aL
         O1qA6mQ6rDo4HBPWg4Plk/1R9EFeAgxVaLuRYSiVMfXWOfpGlLjD34RSNsziiINgJOUO
         baESmCAYuVixfBpbxlW17up4U1awOgkWAeguZezisj4IqTwvapXUKz7+4lpXRxBb84L6
         PLdg==
X-Forwarded-Encrypted: i=1; AL+hErGxBjoSrBtiEtvlQloc7bWaXTbBxuhziYfChP/yIo+CmCYArRKE5YLaECocjkKEdVj0XEgNFvWqnQ4oLr5KQLcv@vger.kernel.org
X-Gm-Message-State: APuU4Z83ecQx6Xj+qtdK6jWLOVLw9Xv/L3DTzBFip8uNHJjs2Xhb25Vj
	7tZ8lYPE7CiesvSVshEQwNA6BRij63JoO+S58GxVNkUGYcxQPsMJrk9S
X-Gm-Gg: AZFdTZcQLygi21eo02DS6oAgrT1d/fa0+4yihI9Utv8P/TNCOF6i+NbSXXq25gt/Zoa
	ZxMMiDlzJzOMlE6sIHPbjlGxLRBpT92EiAQfaG3BYnMCkwDnNA3os4OTURxK0J+vnCqbIiY79Zc
	SkGqk7D49abfQIlIk1xKbUs2d8oGLgJ0mxOlgyn2DXObuuumf1AqeQb4tNyBW8h9F5Cu6KJRnFh
	wwJU2PuJVT1/A6ltUDCH/Cen/1uXNOcqCilA+2Ng+tZOfPCQbKY0HvLL6qkUoooZQkEMw2IqOb0
	70NwwulmAkhwr5a+fJ2UKuH78mlVXDSxTV6cIpISBJboIbg09Lkg/uSbVGxODdopMJt91EGVMIG
	T+iVdQm1/WDu34zKCN42wv/nawMteIf0LTMzOToJVp3lubi+1LEBtdxNFmdyijFWgPDXmLyvx90
	NNDk44YJLAnjt6ULLfJ63bYO11o3iqd04Jjm5J84emKf+CGQB99rlFCUdAjtYhT1ne97QwjrFIs
	sagCHsdn1bg2Sn2rHogDa6O67HuuUKr8OQriUNY5ARze7gQvJobehRq/bkvFXDcZotu8u34G6iq
	d4r1VAhjvuC7TBQNfxQpwsctwID9a1xAvLvhJppuDwREqmlZKcAAo8q6M8lp6pgHgjggrK6rokw
	RI7OGVoZ3+F/StXJxN43ApoDlj98eZ3nqK+ojft1GRAHQCADXJs0=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512;
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org> <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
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

Applied to for-next branch, thanks.

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi
