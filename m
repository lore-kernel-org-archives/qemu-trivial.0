Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C65606A31C
	for <qemu-trivial@archiver.kernel.org>; Sun, 29 Nov 2026 14:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFAo1iaw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xXgCJ-00076A-RF; Sun, 29 Nov 2026 09:48:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xXgCH-00075i-8S
 for qemu-trivial@nongnu.org; Sun, 29 Nov 2026 09:48:09 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xXgCF-0003xe-G8
 for qemu-trivial@nongnu.org; Sun, 29 Nov 2026 09:48:08 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so87299835e9.1
 for <qemu-trivial@nongnu.org>; Sun, 29 Nov 2026 06:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795963685; x=1796568485; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zdMrmTWe0x6HRPabdP2E5uPE8uEWNcaLXL/D1zzBaoU=;
 b=RFAo1iaw4G+M6d9KtE6xPxvCmRmOt/P7zam+bpovliD+jJueQetVcoIrXDyn+Si9jK
 ZFJuXTnPyjUgS9bu/D9XzyLEolTnAtDpRuGSvjo7QfaCEpDB1BZ6qfzZXE/msE/DJR6S
 mWXS2guS3M2EhRktIIYduvodcslFAEja+VEkrFbRJqedCMeCxe3AKSvCTd93HfnryyNl
 /tbdI0xwpvVorIY6XHWKNC8egA7UymY5YhZzkPDrpfN3cuva99wymhUOQ06Xf4LhdfT9
 S/9dcmpSPoF9M5ZgDcfR4zlzrhOnwTzC9+tfQPUGFQHo1ofI2TmVeVmf79DPbQCdp4Bu
 vzZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795963685; x=1796568485;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zdMrmTWe0x6HRPabdP2E5uPE8uEWNcaLXL/D1zzBaoU=;
 b=NRTu9al8Y9DkwgDMHehp+2F256LqAUn+XwwICU7z/qPwrTJTOTZdL4piZzeIjVFZvE
 HiyNMia60+KGAqZE5exg8gVBM6SstB5skEzfaRTGRSm/SedBujCaeQsiSgNQb6/x3dGU
 Z050BNQyurZwoLHtJDrRqUNcxMa5OFmUQHE+DTWLpzCqyfmzJE994iQa5AiOQ7aQNhcb
 z4Crj2Sw/rpT4gZdRQHWgel0rpbS0NG9L1xag52dNe5HyLcCwxJbYki6H0M244A+AP4W
 MX5l0EbmwFvDh4tw4A3oFkHpEhPUiIDFaN1Ne+1StYx20+JC3shheX7Sov6pVroanq8U
 tImw==
X-Gm-Message-State: APuU4Z9BdkrXe9MVqL97FU1bJ5KoZ5TTqonK2uqNvqKeAhWjyQ7vz1CZ
 HlDa02gA6chBv6Kjd55r3Ue5WiebNePZT7guJAfN4dfINfE8sEIPM5/M
X-Gm-Gg: AZFdTZfWNx2tMRUbPZBSnZwSCY26fp1pvvQ89+EkquqV/5IG4Smy04W4nf5neAJpJg2
 Y06yhzW4yKqfZEaVMv+pXE3T/ZJE+nnIJoXYIuSMhXyH9oGf+ohQPVTuXkwz4HMHUeZcAk7nqD8
 fLW8B12sTHnSo21JrvtDP7FFWctItGeYyHRPrTeNsYMWgCfgBFwADzKZ6wtlzaHjDRl1z3hg80M
 Lr5hwWQKUyfZYq2GRRQ7K0WiBvD3HjzvoItGENEKXEVfO+ff93w6Feh7z5rWoNyuYTye4F6FLLC
 XPWn3ax1dH9X6lfQHhiKLA6sGWhBxBwTBeFdJODEcli4caQBj+6QuRuQmR7bedao0pgEPLwBZrB
 feMra5pyqHsGZr1Gi7eidGaijFtsjDjSE53kjH9NKLQgXE7awxN5N6IadwUrJ9AItr1oNszmGUW
 slkJCJjBTnKOGjGAA8hPayuqn5f/NaplgazRD2tsEuwXjwVlsa9hUj7IWPREBeMD3JMohVEKzR0
 Xi1yrMGgOZyLG5QPeIjkJndvlZv+HVctuJ6dIpwHMv9vZM4mWIUFhIG/3Ryz5Ofbhp0ipZU2SsD
 7Hs4X4yTbeh5mPR8RnxQfS50g9Omlaa985cL4gGo4xAamlv3SBCDFeFPDOjxD+L5t8tiyFLCI6e
 Osv7vIC7el7gg5sSvbKuSUdJ1JY0gAdq9Pmj8EpprT2PyIoyjVA==
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bb88814405mr629962455e9.13.1795963685106; 
 Sun, 29 Nov 2026 06:48:05 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([129.45.67.49])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884b8429sm1342607795e9.14.2026.11.29.06.48.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 06:48:04 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: philmd@oss.qualcomm.com
Cc: qemu-trivial@nongnu.org
Subject: Re: [PATCH 0/3] hw/dma/i8257: 3 trivial fixes
Date: Sun, 29 Nov 2026 15:48:02 +0100
Message-ID: <20261129144802.10184-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119220838.52034-1-philmd@oss.qualcomm.com>
References: <20261119220838.52034-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-wm1-x32b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, 

I think you forgot to send the individual patches for this series.

Cordially,

