Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550385;
	b=TED+7PVsNlCKWdTDt1CK1+GsCJA6OlvH5C0dA8948CwwxyimhjkMOg/xU126lR0kDWEw
	 sDgYwL58auLcXdV7Lkbz5OLDDC7dlG4AIco5Qxp8+vSGQOd3B82fpk5Eseuw8Nfiy5p7f
	 0u93H0srNMYgtFVUzfmhfDnaBIn8Pa+TP9JawSczU2izGi9Nq4edMAS+BbV3xeriQtFAO
	 YThZ1HndJy/Y5NFshSJYPrxsVnmXt7lfjIxW1uzbJkoB+yOa7OE0earLIy4GeqP2HLo8P
	 lROV+hn2908DTF31Fn2Geq7G9hU2qeRXEFYvvH5bgrSuuQt/4cgKh0vuFemQ+yrBtkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
	b=aw6ykdedU4sJO/W1COFKVP3ar+OiORcwJBnzcS9PFr+Y9oeLaVzV//KunSkpHK+jiqEz
	 KoKPrJuy1AXyXqak05OPkOeuQwcLvlChlzcBg9OdiKlg1gx4sgXj0Erm8iML+eU/lV5En
	 2MMDsMBAZ2wIDk55NJ2NAwgDQKYSQwr2SME0LCNV7nL2nEehmezHTVNN+k6JVJfmOsGz+
	 3ikx2sEqQxCGqrHCHwZthjc7oJ5cmxZcVoaJsJax0UfKa+wf7A3NQdc0lhdwP0+qG4TeH
	 hPPoAzVd1k0OE101jdjPh7PXz1t+4maVy9ZIF4zpSt1opvDAQVoeyzQPf066JQMUccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E77606A68C
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 13:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E77606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so716024366b.2
        for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 05:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550384; x=1799155184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=yZNyCZ2CzFBnLFub2xq6tgP3mWSkzKzKMzxAWEC/4vPCVAvXIxNJu8keCpeHTAvKrD
         GhtqM7HbzzArVS4m/ZbI6/em/efStGETQ7aKJjofs/km0kdW6XzI5OcRgp55AAdnSfb2
         GM4x3fH9pVnag6tu3bNnXVR5U30QTaNxMyxY1vfrDVlyUW1jMg1hXb1mLnNBY8EJ7png
         vuqkhz1R9aZbHVQ646b+hR3p4lRCVaZEVwxGr++4fIbuPjRbKS7m5thKRhFpFo46/8v+
         tdbW/JCv+y6dbAfP7CoVoAl4y/4s7oSd8hkSVNtKbf6pJjSJUV6nesE7LlMVET0aboAW
         ne7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550384; x=1799155184;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=PwFt+z9xqkAUDmezkhZOdO4GWTLVctKnKRa/xxYVICh4UmdZgXUiy04G6L2Sbgz3eF
         nwrIBe5PPjUOqS2o2KW5rUsaMBxWYzgi/0nueghG5DIvsQJ37wlpyLRr3hxwZfqTLxxM
         78i1qXCU1t4SuNiuZeKEBnIHtVSyk4aGLCyPYEKSyKRr8LVkBddvBEONbDhfCTm4ZebD
         8igOs19bBrvGeBFsmzuczcgheOyBKRpd8c5TROjqV8CHbXJ4wB6kflHN7rTjwXdT8Np9
         xeTzaL2mm/iOmI3WIRPJiOnVAucP6ukjpxqb59O2nUkxfIGjWN044e7YJC1jcBVjs1E8
         n2Hw==
X-Forwarded-Encrypted: i=1; AL+hErFhJDBkn8da0xGGLsniXUm06SrzndtgCGcdUo7YFzEJOuS1dbMjQ254vNsTav8w1Y0WFueh/NSjucTsg2UJmJlu@vger.kernel.org
X-Gm-Message-State: AB4q+uF6z0rSCRbhEGFhdZt93n3/Hg1ZD53IRuzeOOnRkqb8nUEH9YVG
	+ujlzaPmWIoBDchbO6jOGRL7OyOccWc6peF6wnGUFJpWNbDAaQiODSRSEN+pGJwRPQ==
X-Gm-Gg: AZFdTZettHUQJc3xDh2HEVz444sg3WqgpVf+mNHQXCHE6pHrdrW5ld6Mu4npSS2IOtN
	ZaR4BzV5CF5odBvKh7j3MqP1KRpfH6cUcYqZcrLMCCjcGiw5UV6XF+l5sexPBNbSLEfS5BvaASe
	mhuJZWfX3ZmPNpi9iBs7264E4xpfF2d8Y4Ki6/ZwEgIRRYomtL9jC7TAj4bAeuy9WSZpjldN4SV
	3qsBty7EJrHc+VZyNy/vPl8WinIyuhvOLL5OlI/PkpF7xYncyqK2gWhVte1/jPhDNBPta29qp7H
	bszx5dclkH5L0UEbhLhCvWyxx7ubn7EleARxcyI2nhomcZ8J15lTj6FbteZiAJUqfaI61Kqbbdd
	r+e23g+G1ONTzPr1TbI7tIXKCJcPYniUECBs4IEap7jX8A5tpLmWomlrBJVW1hJjSOlAfWEWBma
	9HMIS6z+MzO+fFLuaO6/xAAzTIvtkIDOPl9+AtplHD0L2QTM0+H63OPRBYXujgw7t7p8suhYHS8
	IA+GycGGMGj7gHKGbRR8f4yiUT/tXakfZgXFf/hu0Zc6EasIR2W19ffbJUrln95Bvvfu+kfmyo9
	DggNB79U+rea1AGZ0txT7/wBZp21gvKnTHNOBb6eS35EMZO/mJr85rEf6v88T2cODJb9vtWRUgA
	rl6h5MY5I1XhFk9oyech6bzwvTsaUvx6jgg27mMw+vkpsHHuyOd5gR932XTaorPDaJzuR3BsnYi
	7OvA21mKV7T2wqQq0yA3iYhPSJ6ejk02mvDrODXJe1o0Kx9g4jpsOB/ucaQLsWNZNd75Gd+5kiy
	e9DkEjbvOqK3lM9YfXRn5Kx1h2JqJqEcR7D2PrhzR93d+2XAx9ddi499/1tDMCKNTbcH9an+2W6
	22auNCz3xKSVt03xoyX7qOZBq0vZRTfgaKRgHDdxoH1XA9pQdwUGkG6UbyVZNEU=
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id a640c23a62f3a-c59ea815e86mr1317592166b.26.1798550383671;
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm864944466b.13.2026.12.29.05.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Tue, 29 Dec 2026 14:19:41 +0100
Message-ID: <20261229131941.6787-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
References: <20261228131600.pil-v4-1-julius@bairaktaris.de> <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:55:17 +0100, Krzysztof Kozlowski wrote:
> It was reviewed, are these above reasons to drop review?

Yes. The version you reviewed asked for two register blocks and three
resets on QCS404 as well. v4 has one block and two resets there, makes
the resets required, rejects cx-supply on IPQ8074 and adds an example.
I did not want to keep your tag on a schema you had not seen.

Julius
