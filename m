Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249580;
	b=40RMefCp56RWHnreyeqiTE0LC87ZFfadMwenD9slndNI/hRBqCfTa2NScMpZOLrf17+m
	 56W4zk+xpDonhh5St4tFfJgIv/TpOahYM7Y9ahpZV1cnYiJlayW9S4HK+e3UYYh3XscNs
	 HDa3g/xpu40R9HcIDzB06cmMHcU3/Szb3j/pmM7aU8DiNuYZBulQddwSqBQ9qEcMr1VVv
	 89R2X46pl0r7ElIrrqLAFyGPpK/gs+PJHYgsPWqom3/7E+XBn2tZHsLnjALu6oP1XNXZu
	 jWJS9NXG1fh9SNR2NJLJAhmQamscXOmlwuFlT5hFWnxp4OQEv+zxigQP3Ix5t0tq+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249580;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:Message-ID:
	 References:X-Pmail-ID:From:To:Cc:Subject:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=RCPxOKqmpExPYuwz4tcI4g9vwg8rxe2/pdCx17Ha2RU=;
	b=clZPJrpi2jUz+vszBDppla/BbadxC2QY/iPa77ot2qyM0ylDtB8d8BXgaC8pldQcRIyW
	 ZA2BmEdD5U3x3d7QdDxwL4oF3N63XOHvtS+U3wlW3U04I/NJCwPLDPTfwLa3xHdhIqUiY
	 Z5MjOoofcPCRdse+O/IeX+2RZoImxzuRJ4+eJMtWrtLDMB6yr9gKwtETCKJTc/w5EbYu/
	 4xHOnpswAczmmFzkU05VJQsOwa2vWe9T/X884YOryLem5htV7mlidM7A6ICrTLSgKQGSB
	 Rsm318XHEy+C6xBqHroZabJH0UN4i6HfmeOcMn1VE/goJgn4mu8bgY7PCLFtXuGrR9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=brar.si;
	spf=pass smtp.mailfrom=rsend.brar.si;
	dkim=pass header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=ieB58H7w;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=oxe5Fiv7;
	arc=none smtp.remote-ip=23.251.234.54
Received: from e234-54.smtp-out.ap-northeast-1.amazonses.com (e234-54.smtp-out.ap-northeast-1.amazonses.com [23.251.234.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E6F606A31D;
	Mon, 14 Dec 2026 11:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=brar.si
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.brar.si
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=ieB58H7w;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=oxe5Fiv7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=brar.si; t=1797249578;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=RCPxOKqmpExPYuwz4tcI4g9vwg8rxe2/pdCx17Ha2RU=;
	b=ieB58H7wo+3wnFUEFybfsjyhm13znWsfCzzjH4YXThVvFdUcaxuVYNltJhZV54Dg
	3j5N1NMOrHqFQqO98HLFIZaeTInCqqBewwCzu++gg2NI50KpAK07IBI9MwmKKZdXPL5
	QEdbPrSQhJkxgjTTNMnZprFeqT8oAFAJHC6Jsmac=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797249578;
	h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=RCPxOKqmpExPYuwz4tcI4g9vwg8rxe2/pdCx17Ha2RU=;
	b=oxe5Fiv7kfjB4BKo0l8xEMkdR2m4pwRWzJiYMWk0XO+TToq3kMTSd3uqw3nRIEQe
	KLFPwCWHsQeT/E2gW+6dMSFysJGQ0/194LpXoXkvYMWvVQWoqybxi7g3b2bO3BJ0yT0
	P9I6txHTHebJ39hPDLJP9G5DLTZmgpRsY2fJOw/8=
In-Reply-To: <20261024-adsp-sm7250-v2-1-ef278af8da5d@brar.si>
Message-ID: <010601a2746c346e-d963196d-8db5-4fe3-b060-154ad53e968b-000000@ap-northeast-1.amazonses.com>
References: <20261024-adsp-sm7250-v2-1-ef278af8da5d@brar.si>
X-Pmail-ID: <1797249577650.6d5607222271@brar.si>
From: Ishu Brar <patches@brar.si>
To: andersson@kernel.org, mathieu.poirier@linaro.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	mani@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: remoteproc: qcom,sm6350-pas: Document
 SM7250 ADSP
Content-Transfer-Encoding: 7bit
Date: Mon, 14 Dec 2026 11:59:38 +0000
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.5YL5VvZ+qZ0e19wo5UdMspzrKjMAjMWs/SlfuwHJq77JVCQWpVGwyETo7FaXf+sztO4bYMxF6WHssrYHSY+K7X2T1EZhOskwm44pQQStdKG0Jdj3d5ybzIXFkMTcPBXllY63oWIrFhJN26LFqLzTuHiXuqj9UCHxIuFhxi7IM0GCfceBHtKocmWdFsR9dK9X:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.14-23.251.234.54

Hi Bjorn, Mathieu,

Gentle ping on this one.

Thanks,
Ishu Brar
